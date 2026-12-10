import 'package:flutter/material.dart';

import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/core/domain/user_profile.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/core/services/settings_service.dart';
import 'package:nutrinutri/core/services/sync_service.dart';
import 'package:nutrinutri/core/utils/calorie_calculator.dart';
import 'package:nutrinutri/features/settings/domain/ai_model_info.dart';
import 'package:nutrinutri/features/settings/domain/ai_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_controller.g.dart';

/// Sentinel used by [SettingsState.copyWith] to distinguish "argument omitted"
/// from "explicitly set to null" for nullable fields like [fallbackModel].
const Object _kUnset = Object();

class SettingsState {
  SettingsState({
    this.isLoading = false,
    this.isSyncing = false,
    this.selectedProvider = kDefaultProviderId,
    this.selectedModel = kDefaultAiModel,
    this.fallbackModel = kDefaultFallbackModel,
    this.gender = 'male',
    this.activityLevel = 'sedentary',
    this.homeMetricTypes = defaultHomeMetricTypes,
    this.languageCode,
    this.restSeconds = 60,
    this.restVibration = true,
    this.restSound = 'beep',
  });

  final bool isLoading;
  final bool isSyncing;
  final String selectedProvider;
  final String selectedModel;
  final String gender;
  final String activityLevel;
  final List<NutritionMetricType> homeMetricTypes;

  final String? fallbackModel;

  /// UI language override ('en', 'pt'); null means follow the system locale.
  final String? languageCode;

  /// Default rest between workout sets, in seconds.
  final int restSeconds;

  /// Whether the rest-finished notification vibrates.
  final bool restVibration;

  /// Rest-finished notification sound key (none/beep/bell/system).
  final String restSound;

  /// Whether the currently selected provider uses OpenRouter's rich preset
  /// model list (true) versus a free-text model id field (false).
  bool get usesModelPresets => selectedProvider == kDefaultProviderId;

  SettingsState copyWith({
    bool? isLoading,
    bool? isSyncing,
    String? selectedProvider,
    String? selectedModel,
    Object? fallbackModel = _kUnset,
    String? gender,
    String? activityLevel,
    List<NutritionMetricType>? homeMetricTypes,
    Object? languageCode = _kUnset,
    int? restSeconds,
    bool? restVibration,
    String? restSound,
  }) {
    return SettingsState(
      isLoading: isLoading ?? this.isLoading,
      isSyncing: isSyncing ?? this.isSyncing,
      selectedProvider: selectedProvider ?? this.selectedProvider,
      selectedModel: selectedModel ?? this.selectedModel,
      fallbackModel: identical(fallbackModel, _kUnset)
          ? this.fallbackModel
          : fallbackModel as String?,
      gender: gender ?? this.gender,
      activityLevel: activityLevel ?? this.activityLevel,
      homeMetricTypes: homeMetricTypes ?? this.homeMetricTypes,
      languageCode: identical(languageCode, _kUnset)
          ? this.languageCode
          : languageCode as String?,
      restSeconds: restSeconds ?? this.restSeconds,
      restVibration: restVibration ?? this.restVibration,
      restSound: restSound ?? this.restSound,
    );
  }
}

@riverpod
class SettingsController extends _$SettingsController {
  @override
  SettingsState build() {
    return SettingsState();
  }

  Future<void> loadSettings({
    required void Function(String key) onKeyLoaded,
    required void Function(String modelId) onCustomModelLoaded,
    required void Function(UserProfile profile) onProfileLoaded,
    required void Function(String modelId) onCustomFallbackLoaded,
    required void Function(String url) onCustomBaseUrlLoaded,
    required void Function(String instructions)
    onNutritionistInstructionsLoaded,
    required void Function(String instructions) onTrainerInstructionsLoaded,
  }) async {
    final settings = ref.read(settingsServiceProvider);

    final key = await ref.read(apiKeyProvider.future);
    if (key != null) {
      onKeyLoaded(key);
    }

    state = state.copyWith(languageCode: await settings.getLanguage());
    state = state.copyWith(
      restSeconds: await settings.getRestSeconds(),
      restVibration: await settings.getRestVibration(),
      restSound: await settings.getRestSound(),
    );

    final provider = await settings.getProvider();
    state = state.copyWith(selectedProvider: provider);

    final customBaseUrl = await settings.getCustomBaseUrl();
    if (customBaseUrl != null) {
      onCustomBaseUrlLoaded(customBaseUrl);
    }

    // Only OpenRouter uses the preset dropdown; every other provider stores a
    // free-text model id which is surfaced through the custom model field.
    final usesPresets = provider == kDefaultProviderId;

    final nutritionistInstructions = await settings
        .getNutritionistInstructions();
    if (nutritionistInstructions != null &&
        nutritionistInstructions.isNotEmpty) {
      onNutritionistInstructionsLoaded(nutritionistInstructions);
    }

    final trainerInstructions = await settings.getTrainerInstructions();
    if (trainerInstructions != null && trainerInstructions.isNotEmpty) {
      onTrainerInstructionsLoaded(trainerInstructions);
    }

    final model = await settings.getAIModel();
    final isKnownModel =
        usesPresets && availableModels.any((m) => m.id == model);

    if (isKnownModel) {
      state = state.copyWith(selectedModel: model);
    } else {
      state = state.copyWith(selectedModel: 'custom');
      onCustomModelLoaded(model);
    }

    final fallback = await settings.getFallbackModel();
    if (fallback != null) {
      final isKnownFallback =
          usesPresets &&
          availableModels.any((m) => m.id == fallback && m.id != 'custom');
      if (isKnownFallback) {
        state = state.copyWith(fallbackModel: fallback);
      } else {
        state = state.copyWith(fallbackModel: 'custom');
        onCustomFallbackLoaded(fallback);
      }
    }

    final profile = await settings.getUserProfile();
    if (profile != null) {
      state = state.copyWith(
        gender: profile.gender,
        activityLevel: profile.activityLevel,
        homeMetricTypes: profile.dashboardMetricTypes,
      );
      onProfileLoaded(profile);
    }
  }

  void updateProvider(String providerId) {
    state = state.copyWith(selectedProvider: providerId);
  }

  /// Applies and persists the UI language immediately (null = system locale).
  Future<void> setLanguage(String? code) async {
    await ref.read(settingsServiceProvider).saveLanguage(code);
    state = state.copyWith(languageCode: code);
    ref.invalidate(languageCodeProvider);
  }

  Future<void> setRestSeconds(int seconds) async {
    await ref.read(settingsServiceProvider).saveRestSeconds(seconds);
    state = state.copyWith(restSeconds: seconds);
  }

  Future<void> setRestVibration(bool enabled) async {
    await ref.read(settingsServiceProvider).saveRestVibration(enabled);
    state = state.copyWith(restVibration: enabled);
  }

  Future<void> setRestSound(String sound) async {
    await ref.read(settingsServiceProvider).saveRestSound(sound);
    state = state.copyWith(restSound: sound);
  }

  void updateModel(String modelId) {
    state = state.copyWith(selectedModel: modelId);
  }

  void updateFallbackModel(String? modelId) {
    state = state.copyWith(fallbackModel: modelId);
  }

  void updateGender(String gender) {
    state = state.copyWith(gender: gender);
  }

  void updateActivityLevel(String level) {
    state = state.copyWith(activityLevel: level);
  }

  void updateHomeMetric(int slot, NutritionMetricType metricType) {
    final next = normalizeHomeMetricTypes(state.homeMetricTypes).toList();

    if (slot < 0 || slot >= next.length) return;
    next[slot] = metricType;
    state = state.copyWith(homeMetricTypes: normalizeHomeMetricTypes(next));
  }

  Future<void> save({
    required String apiKey,
    required String customModel,
    required String customFallbackModel,
    required String customBaseUrl,
    required String nutritionistInstructions,
    required String trainerInstructions,
    required String age,
    required String weight,
    required String height,
    required String calorieGoal,
    required Map<NutritionMetricType, String> metricGoalInputs,
    required List<NutritionMetricType> homeMetricTypes,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      final settings = ref.read(settingsServiceProvider);
      await settings.saveApiKey(apiKey.trim());
      await settings.saveProvider(state.selectedProvider);
      await settings.saveCustomBaseUrl(customBaseUrl.trim());
      await settings.saveNutritionistInstructions(nutritionistInstructions);
      await settings.saveTrainerInstructions(trainerInstructions);

      final usesPresets = state.usesModelPresets;

      String modelToSave;
      if (usesPresets) {
        modelToSave = state.selectedModel == 'custom'
            ? customModel.trim()
            : state.selectedModel;
      } else {
        // Free-text providers store whatever the user typed, defaulting to the
        // provider's suggested model when left blank.
        modelToSave = customModel.trim();
        if (modelToSave.isEmpty) {
          modelToSave = providerById(state.selectedProvider).suggestedModel;
        }
      }
      if (modelToSave.isNotEmpty) {
        await settings.saveAIModel(modelToSave);
      }

      final String? fallbackToSave;
      if (usesPresets) {
        fallbackToSave = state.fallbackModel == 'custom'
            ? customFallbackModel.trim()
            : state.fallbackModel;
      } else {
        final trimmed = customFallbackModel.trim();
        fallbackToSave = trimmed.isEmpty ? null : trimmed;
      }
      await settings.saveFallbackModel(fallbackToSave);

      final parsedAge = int.tryParse(age.trim());
      final parsedWeight = _parseGoal(weight);
      final parsedHeight = _parseGoal(height);
      final parsedCalorieGoal = _parseGoal(calorieGoal);

      if (parsedAge != null &&
          parsedWeight != null &&
          parsedHeight != null &&
          parsedCalorieGoal != null &&
          parsedCalorieGoal > 0) {
        final metricGoals = <NutritionMetricType, double>{};
        for (final entry in metricGoalInputs.entries) {
          final parsed = _parseGoal(entry.value);
          if (parsed != null && parsed > 0) {
            metricGoals[entry.key] = parsed;
          }
        }

        await settings.saveUserProfile(
          age: parsedAge,
          weight: parsedWeight,
          height: parsedHeight,
          gender: state.gender,
          activityLevel: state.activityLevel,
          calorieGoal: parsedCalorieGoal,
          metricGoals: metricGoals,
          homeMetricTypes: normalizeHomeMetricTypes(homeMetricTypes),
        );
      }

      ref.invalidate(apiKeyProvider);
      ref.invalidate(aiServiceProvider);
      ref.invalidate(userProfileProvider);
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  double? _parseGoal(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    if (normalized.isEmpty) return null;
    return double.tryParse(normalized);
  }

  Future<SyncResult> sync() async {
    state = state.copyWith(isSyncing: true);
    try {
      return await ref.read(syncServiceProvider).sync();
    } finally {
      state = state.copyWith(isSyncing: false);
    }
  }

  Future<void> signIn() async {
    await ref.read(syncServiceProvider).signIn();
  }

  Widget? get webSignInButton => ref.read(syncServiceProvider).webSignInButton;

  Future<void> signOut() async {
    await ref.read(syncServiceProvider).signOut();
  }

  // Only vision-capable models are listed — food logging supports photos, and
  // text-only models (e.g. DeepSeek, Nemotron) fail on image input.
  // Prices are shown per 100 logs (≈ a month of typical use) so they are easy
  // to picture; they come from the real average cost-per-call in the
  // OpenRouter activity log (2026-07-09, extended 2026-08-18 for the newer
  // entries) × 100. Accuracy is 100% minus the median calorie error %, from
  // test/benchmark_report/index.md of the food-benchmark run
  // (test/benchmark_ai.dart). Both are measured, not estimated.
  //
  // Ordered best-first by value — balancing accuracy, price, and speed —
  // so the top of the list is the smart default. 'custom' stays last.
  final List<AIModelInfo> availableModels = const [
    // Free vision models: useful when the user has no paid credit. They share
    // the OpenRouter key and have daily free-tier limits.
    AIModelInfo(
      id: kDefaultAiModel,
      name: 'Gemma 4 31B (grátis)',
      price: 'Grátis',
      description:
          'Modelo grátis com visão no OpenRouter; tier grátis tem limite diário',
    ),
    AIModelInfo(
      id: kDefaultFallbackModel,
      name: 'Nemotron 3.5 Super VL (grátis)',
      price: 'Grátis',
      description:
          'Modelo grátis de visão usado como reserva quando o principal falha',
    ),
    AIModelInfo(
      id: 'google/gemini-3.5-flash',
      name: 'Gemini 3.5 Flash',
      price: r'~$0.22 / 100 logs',
      accuracy: 96,
      description:
          'Padrão recomendado — rápido, barato, multilíngue e entre os mais precisos',
    ),
    AIModelInfo(
      id: 'google/gemini-3.7-flash',
      name: 'Gemini 3.7 Flash',
      price: r'~$0.14 / 100 logs',
      accuracy: 95,
      description:
          'Boa precisão pelo preço, mas ~3x mais lento que o 3.5 Flash sem ganho de precisão',
    ),
    AIModelInfo(
      id: 'google/gemini-3-flash-preview',
      name: 'Gemini 3 Flash',
      price: r'~$0.07 / 100 logs',
      accuracy: 93,
      description:
          'O mais barato e rápido, mas o 3.5 Flash é mais preciso por um pouco mais',
    ),
    AIModelInfo(
      id: 'x-ai/grok-4.3',
      name: 'Grok 4.3',
      price: r'~$0.25 / 100 logs',
      accuracy: 95,
      description:
          'Boa precisão com custo baixo, mas mais lento que os modelos Flash',
    ),
    AIModelInfo(
      id: 'anthropic/claude-opus-4.8',
      name: 'Claude Opus 4.8',
      price: r'~$0.69 / 100 logs',
      accuracy: 95,
      description:
          'Rápido e preciso, mas o 3.5 Flash iguala por um terço do preço',
    ),
    AIModelInfo(
      id: 'anthropic/claude-sonnet-5',
      name: 'Claude Sonnet 5',
      price: r'~$0.41 / 100 logs',
      accuracy: 94,
      description: 'Equilibrado: custo médio, velocidade média, boa precisão',
    ),
    AIModelInfo(
      id: 'openai/gpt-5.6-luna-pro',
      name: 'GPT-5.6 Luna Pro',
      price: r'~$0.23 / 100 logs',
      accuracy: 94,
      description:
          'Iguala a precisão do Claude Sonnet 5 por quase metade do preço, mas é o 2º mais lento da lista',
    ),
    AIModelInfo(
      id: 'openai/gpt-5.5',
      name: 'GPT-5.5',
      price: r'~$1.17 / 100 logs',
      accuracy: 96,
      description: 'O mais preciso no geral, mas lento e caro',
    ),
    AIModelInfo(
      id: 'google/gemini-3.1-pro-preview',
      name: 'Gemini 3.1 Pro',
      price: r'~$1.37 / 100 logs',
      accuracy: 95,
      description: 'Lento e caro, sem ganho de precisão sobre o 3.5 Flash',
    ),
    AIModelInfo(
      id: 'openai/gpt-5.6-terra-pro',
      name: 'GPT-5.6 Terra Pro',
      price: r'~$1.70 / 100 logs',
      accuracy: 95,
      description:
          'Mesma precisão de opções bem mais baratas — o mais caro e entre os mais lentos da lista',
    ),
    AIModelInfo(
      id: 'minimax/minimax-m3',
      name: 'MiniMax M3',
      price: r'~$0.07 / 100 logs',
      accuracy: 93,
      description:
          'Barato, mas mais lento e com precisão mediana, com erros grandes ocasionais',
    ),
    AIModelInfo(
      id: 'openai/gpt-5.4-mini',
      name: 'GPT-5.4 Mini',
      price: r'~$0.09 / 100 logs',
      accuracy: 88,
      description: 'Muito rápido e barato, mas claramente o menos preciso',
    ),
    AIModelInfo(
      id: 'google/gemma-4-31b-it',
      name: 'Gemma 4 31B',
      price: r'~$0.01 / 100 logs',
      accuracy: 89,
      description:
          'O mais barato de todos, mas o menos preciso — espere erros grandes em alguns alimentos',
    ),
    AIModelInfo(
      id: 'xiaomi/mimo-v2.5',
      name: 'MiMo V2.5',
      price: r'~$0.02 / 100 logs',
      accuracy: 88,
      description:
          'Muito barato, mas lento demais (~30s por registro) e entre os menos precisos',
    ),
    AIModelInfo(
      id: 'custom',
      name: 'Modelo personalizado do OpenRouter',
      price: 'Varia',
      description: 'Avançado, não recomendado',
    ),
  ];

  int calculateDailyCalories({
    required int age,
    required double weight,
    required double height,
    required String gender,
    required String activityLevel,
  }) {
    return CalorieCalculator.calculateDailyCalories(
      weightKg: weight,
      heightCm: height,
      age: age,
      gender: gender,
      activityLevel: activityLevel,
    );
  }
}
