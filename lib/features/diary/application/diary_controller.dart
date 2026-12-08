import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/core/domain/user_profile.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/core/services/ai_service.dart';
import 'package:nutrinutri/core/utils/icon_utils.dart';
import 'package:nutrinutri/features/dashboard/presentation/dashboard_providers.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/features/diary/domain/food_analysis.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'diary_controller.g.dart';

/// Describes a failed AI analysis in terms suitable for showing to the user.
class AnalysisFailure {
  const AnalysisFailure({required this.title, required this.message});

  /// What was being analyzed (the user's prompt, or a generic label).
  final String title;

  /// The error text: OpenRouter's own message or a "no internet" message.
  final String message;
}

/// Emits an [AnalysisFailure] whenever a background AI analysis ultimately
/// fails, so the UI can surface the concrete error to the user.
@riverpod
Stream<AnalysisFailure> analysisFailures(Ref ref) {
  return ref.watch(diaryControllerProvider.notifier).analysisErrors;
}

@Riverpod(keepAlive: true)
class DiaryController extends _$DiaryController {
  final StreamController<AnalysisFailure> _analysisErrorController =
      StreamController<AnalysisFailure>.broadcast();

  /// Broadcast stream of analysis failures (see [analysisFailuresProvider]).
  Stream<AnalysisFailure> get analysisErrors => _analysisErrorController.stream;

  @override
  FutureOr<void> build() {
    ref.onDispose(_analysisErrorController.close);
  }

  Future<void> addOptimisticEntry({
    required DateTime date,
    required TimeOfDay time,
    String? description,
    String? imagePath,
    EntryType type = EntryType.food,
  }) async {
    final diaryService = ref.read(diaryServiceProvider);
    final timestamp = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    final entry = DiaryEntry(
      id: const Uuid().v4(),
      name: 'Analyzing...',
      type: type,
      metrics: const {NutritionMetricType.calories: 0},
      timestamp: timestamp,
      imagePath: imagePath,
      description: description,
      status: FoodEntryStatus.processing,
      icon: _defaultIconForType(type),
    );

    await diaryService.addEntry(entry);
    _invalidateDay(timestamp);
    unawaited(_analyzeAndFill(entry));
  }

  Future<void> logWater(int amountInMl) async {
    final diaryService = ref.read(diaryServiceProvider);
    final now = DateTime.now();

    final entry = DiaryEntry(
      id: const Uuid().v4(),
      name: 'Water (${amountInMl}ml)',
      type: EntryType.food,
      metrics: {
        NutritionMetricType.water: amountInMl.toDouble(),
        NutritionMetricType.calories: 0,
      },
      timestamp: now,
      status: FoodEntryStatus.synced,
      icon: 'water_drop',
    );

    await diaryService.addEntry(entry);
    _invalidateDay(now);
  }

  Future<void> cancelAnalysis(DiaryEntry entry) async {
    final aiService = await ref.read(aiServiceProvider.future);
    aiService.cancelRequest(entry.id);

    final cancelledEntry = _entryWithStatus(
      entry,
      name: 'Analysis Cancelled',
      status: FoodEntryStatus.cancelled,
      icon: 'warning',
    );
    await ref.read(diaryServiceProvider).updateEntry(cancelledEntry);
    _invalidateDay(entry.timestamp);
  }

  Future<void> retryAnalysis(DiaryEntry entry) async {
    final processingEntry = _entryWithStatus(
      entry,
      name: 'Analyzing...',
      status: FoodEntryStatus.processing,
      icon: _defaultIconForType(entry.type),
    );
    await ref.read(diaryServiceProvider).updateEntry(processingEntry);
    _invalidateDay(entry.timestamp);
    unawaited(_analyzeAndFill(processingEntry));
  }

  Future<void> _analyzeAndFill(DiaryEntry entry) async {
    final aiService = await ref.read(aiServiceProvider.future);
    final settingsService = ref.read(settingsServiceProvider);
    final fallbackModel = await settingsService.getFallbackModel();
    final userProfile = await settingsService.getUserProfile();
    final base64Image = await _imageToBase64(entry.imagePath);

    Object? lastError;

    try {
      final result = await _analyzeEntry(
        aiService: aiService,
        entry: entry,
        userProfile: userProfile,
        base64Image: base64Image,
      );
      await _updateSuccess(entry, result);
      return;
    } catch (error) {
      if (_isCancellationError(error)) {
        return;
      }
      lastError = error;
    }

    if (fallbackModel != null && fallbackModel.isNotEmpty) {
      try {
        final result = await _analyzeEntry(
          aiService: aiService,
          entry: entry,
          userProfile: userProfile,
          base64Image: base64Image,
          modelOverride: fallbackModel,
        );
        await _updateSuccess(entry, result);
        return;
      } catch (error) {
        if (_isCancellationError(error)) {
          return;
        }
        lastError = error;
      }
    }

    await _updateFailed(entry);
    _emitAnalysisError(entry, lastError);
  }

  void _emitAnalysisError(DiaryEntry entry, Object? error) {
    if (_analysisErrorController.isClosed) return;

    final message = error is AiRequestException
        ? error.message
        : 'Could not analyze this entry.\n\n${error ?? 'Unknown error'}';

    final prompt = entry.description?.trim();
    _analysisErrorController.add(
      AnalysisFailure(
        title: prompt != null && prompt.isNotEmpty
            ? prompt
            : _fallbackName(entry.type),
        message: message,
      ),
    );
  }

  Future<void> _updateSuccess(
    DiaryEntry entry,
    Map<String, dynamic> result,
  ) async {
    final analysis = entry.type == EntryType.exercise
        ? null
        : resolveFoodAnalysis(result);
    final metrics = entry.type == EntryType.exercise
        ? {
            NutritionMetricType.calories:
                extractFoodMetrics(result)[NutritionMetricType.calories] ?? 0,
          }
        : analysis!.metrics;

    final updatedEntry = DiaryEntry(
      id: entry.id,
      name: result['food_name'] ?? _fallbackName(entry.type),
      type: entry.type,
      metrics: metrics,
      timestamp: entry.timestamp,
      imagePath: entry.imagePath,
      description: entry.description,
      status: FoodEntryStatus.synced,
      icon: _validateIcon(result['icon'], entry.type),
      durationMinutes: entry.type == EntryType.exercise
          ? _toInt(result['durationMinutes'])
          : null,
      ingredients: analysis?.ingredients ?? const [],
    );

    await ref.read(diaryServiceProvider).updateEntry(updatedEntry);
    _invalidateDay(entry.timestamp);
  }

  Future<Map<String, dynamic>> _analyzeEntry({
    required AIService aiService,
    required DiaryEntry entry,
    required UserProfile? userProfile,
    required String? base64Image,
    String? modelOverride,
  }) {
    if (entry.type == EntryType.exercise) {
      return aiService.analyzeExercise(
        textDescription: entry.description ?? 'Unspecified exercise',
        userProfile: userProfile,
        requestId: entry.id,
        modelOverride: modelOverride,
      );
    }

    return aiService.analyzeFood(
      textDescription: entry.description,
      base64Image: base64Image,
      requestId: entry.id,
      modelOverride: modelOverride,
    );
  }

  Future<void> _updateFailed(DiaryEntry entry) async {
    final failedEntry = _entryWithStatus(
      entry,
      name: 'Analysis Failed',
      status: FoodEntryStatus.failed,
      icon: 'warning',
    );
    await ref.read(diaryServiceProvider).updateEntry(failedEntry);
    _invalidateDay(entry.timestamp);
  }

  DiaryEntry _entryWithStatus(
    DiaryEntry entry, {
    required String name,
    required FoodEntryStatus status,
    required String icon,
  }) {
    return DiaryEntry(
      id: entry.id,
      name: name,
      type: entry.type,
      metrics: const {NutritionMetricType.calories: 0},
      timestamp: entry.timestamp,
      imagePath: entry.imagePath,
      description: entry.description,
      status: status,
      icon: icon,
      durationMinutes: entry.durationMinutes,
    );
  }

  Future<String?> _imageToBase64(String? imagePath) async {
    if (imagePath == null || imagePath.isEmpty) return null;
    final file = File(imagePath);
    if (!await file.exists()) return null;
    final bytes = await file.readAsBytes();
    return base64Encode(bytes);
  }

  bool _isCancellationError(Object error) {
    return error.toString().contains('Request cancelled');
  }

  void _invalidateDay(DateTime dateTime) {
    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);
    ref.invalidate(dayEntriesProvider(date));
    ref.invalidate(dailySummaryProvider(date));
  }

  String _fallbackName(EntryType type) {
    return type == EntryType.exercise ? 'Unknown Exercise' : 'Unknown Food';
  }

  String _defaultIconForType(EntryType type) {
    return type == EntryType.exercise ? 'directions_run' : 'restaurant';
  }

  int _toInt(dynamic val) {
    if (val is int) return val;
    if (val is double) return val.round();
    if (val is String) return int.tryParse(val) ?? 0;
    return 0;
  }

  String _validateIcon(dynamic icon, EntryType type) {
    if (icon is String && IconUtils.availableIcons.contains(icon)) {
      return icon;
    }
    return _defaultIconForType(type);
  }
}
