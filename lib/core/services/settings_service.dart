import 'package:drift/drift.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/core/domain/user_profile.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';

/// Default model for this build: a free, vision-capable OpenRouter model, so
/// photo analysis works without paid credits.
const String kDefaultAiModel = 'google/gemma-4-31b-it:free';

/// Free model used when the primary one fails (e.g. free-tier rate limit).
const String kDefaultFallbackModel = 'nvidia/nemotron-3.5-super-vl:free';

/// Default guidance so the AI answers in Brazilian Portuguese from the first
/// run. Independent of the UI language; the user can edit or clear it in
/// Settings.
const String kDefaultNutritionistInstructions =
    'Responda sempre em português do Brasil, usando nomes de alimentos e '
    'medidas caseiras brasileiras.';

const String kDefaultTrainerInstructions =
    'Responda sempre em português do Brasil.';

class SettingsService {
  SettingsService(this._db, this._deviceId);
  final AppDatabase _db;
  final DeviceIdService _deviceId;

  static const _settingsId = 1;
  static const _profileId = 1;

  Future<({String deviceId, int now})> _audit() async {
    final deviceId = await _deviceId.getOrCreate();
    final now = DateTime.now().millisecondsSinceEpoch;
    return (deviceId: deviceId, now: now);
  }

  Future<void> saveApiKey(String key) async {
    await _updateSettings(
      apiKey: Value(key.trim().isEmpty ? null : key.trim()),
    );
  }

  Future<String?> getApiKey() async {
    return (await _settings())?.apiKey;
  }

  Future<void> saveAIModel(String model) async {
    await _updateSettings(aiModel: Value(model.trim()));
  }

  Future<String> getAIModel() async {
    return (await _settings())?.aiModel ?? kDefaultAiModel;
  }

  Future<void> saveFallbackModel(String? model) async {
    await _updateSettings(
      fallbackModel: Value(
        model?.trim().isEmpty == true ? null : model?.trim(),
      ),
    );
  }

  Future<String?> getFallbackModel() async {
    return (await _settings())?.fallbackModel ?? kDefaultFallbackModel;
  }

  Future<void> saveProvider(String provider) async {
    await _updateSettings(provider: Value(provider.trim()));
  }

  Future<String> getProvider() async {
    return (await _settings())?.provider ?? 'openrouter';
  }

  Future<void> saveCustomBaseUrl(String? url) async {
    await _updateSettings(
      customBaseUrl: Value(url?.trim().isEmpty == true ? null : url?.trim()),
    );
  }

  Future<String?> getCustomBaseUrl() async {
    return (await _settings())?.customBaseUrl;
  }

  Future<void> saveLanguage(String? code) async {
    await _updateSettings(
      language: Value(code?.trim().isEmpty == true ? null : code?.trim()),
    );
  }

  Future<String?> getLanguage() async {
    return (await _settings())?.language;
  }

  Future<void> saveRestSeconds(int seconds) async {
    await _updateSettings(restSeconds: Value(seconds));
  }

  Future<int> getRestSeconds() async {
    return (await _settings())?.restSeconds ?? 60;
  }

  Future<void> saveRestVibration(bool enabled) async {
    await _updateSettings(restVibration: Value(enabled));
  }

  Future<bool> getRestVibration() async {
    return (await _settings())?.restVibration ?? true;
  }

  Future<void> saveRestSound(String sound) async {
    await _updateSettings(restSound: Value(sound));
  }

  Future<String> getRestSound() async {
    return (await _settings())?.restSound ?? 'beep';
  }

  Future<void> saveWorkoutCategory(String category) async {
    await _updateSettings(workoutCategory: Value(category));
  }

  Future<String> getWorkoutCategory() async {
    return (await _settings())?.workoutCategory ?? 'gym';
  }

  Future<void> saveNutritionistInstructions(String? instructions) async {
    await _updateSettings(
      nutritionistInstructions: Value(
        instructions?.trim().isEmpty == true ? null : instructions?.trim(),
      ),
    );
  }

  Future<String?> getNutritionistInstructions() async {
    return (await _settings())?.nutritionistInstructions ??
        kDefaultNutritionistInstructions;
  }

  Future<void> saveTrainerInstructions(String? instructions) async {
    await _updateSettings(
      trainerInstructions: Value(
        instructions?.trim().isEmpty == true ? null : instructions?.trim(),
      ),
    );
  }

  Future<String?> getTrainerInstructions() async {
    return (await _settings())?.trainerInstructions ??
        kDefaultTrainerInstructions;
  }

  Future<void> saveHealthSyncEnabled(bool enabled) async {
    await _updateSettings(healthSyncEnabled: Value(enabled));
  }

  Future<bool> getHealthSyncEnabled() async {
    return (await _settings())?.healthSyncEnabled ?? false;
  }

  Future<void> saveHealthLastSyncAt(int? millis) async {
    await _updateSettings(healthLastSyncAt: Value(millis));
  }

  Future<int?> getHealthLastSyncAt() async {
    return (await _settings())?.healthLastSyncAt;
  }

  Future<void> saveHealthLastSyncError(String? message) async {
    await _updateSettings(
      healthLastSyncError: Value(
        message?.trim().isEmpty == true ? null : message?.trim(),
      ),
    );
  }

  Future<String?> getHealthLastSyncError() async {
    return (await _settings())?.healthLastSyncError;
  }

  Future<void> saveUserProfile({
    required int age,
    required double weight, // kg
    required double height, // cm
    required String gender,
    required String activityLevel,
    required double calorieGoal,
    required Map<NutritionMetricType, double> metricGoals,
    required List<NutritionMetricType> homeMetricTypes,
  }) async {
    final audit = await _audit();

    final goals = <NutritionMetricType, double>{
      ...metricGoals,
      NutritionMetricType.calories: calorieGoal,
    };

    await _db.transaction(() async {
      await _db
          .into(_db.userProfiles)
          .insert(
            UserProfilesCompanion.insert(
              id: Value(_profileId),
              age: age,
              weightKg: weight,
              heightCm: height,
              gender: gender,
              activityLevel: activityLevel,
              homeMetricTypes: Value(serializeHomeMetricTypes(homeMetricTypes)),
              isConfigured: const Value(true),
              updatedAt: Value(audit.now),
              updatedBy: Value(audit.deviceId),
              deletedAt: Value<int?>(null),
            ),
            mode: InsertMode.insertOrReplace,
          );

      await (_db.delete(
        _db.metricGoals,
      )..where((t) => t.profileId.equals(_profileId))).go();

      final goalRows = <MetricGoalsCompanion>[];
      for (final entry in goals.entries) {
        final rounded = _roundMetricValue(entry.value);
        if (rounded <= 0) continue;
        goalRows.add(
          MetricGoalsCompanion.insert(
            profileId: _profileId,
            type: entry.key.index,
            value: rounded,
          ),
        );
      }

      if (goalRows.isEmpty) return;
      await _db.batch((batch) {
        batch.insertAll(_db.metricGoals, goalRows);
      });
    });
  }

  Future<UserProfile?> getUserProfile() async {
    final row =
        await (_db.select(_db.userProfiles)
              ..where((t) => t.id.equals(_profileId) & t.deletedAt.isNull()))
            .getSingleOrNull();

    if (row == null || !row.isConfigured) return null;

    final goalRows = await (_db.select(
      _db.metricGoals,
    )..where((t) => t.profileId.equals(_profileId))).get();

    final goals = <NutritionMetricType, double>{};
    for (final goalRow in goalRows) {
      if (goalRow.type < 0 ||
          goalRow.type >= NutritionMetricType.values.length) {
        continue;
      }
      goals[NutritionMetricType.values[goalRow.type]] = _roundMetricValue(
        goalRow.value,
      );
    }

    return UserProfile(
      age: row.age,
      weightKg: row.weightKg,
      heightCm: row.heightCm,
      gender: row.gender,
      activityLevel: row.activityLevel,
      metricGoals: Map.unmodifiable(goals),
      homeMetricTypes: parseHomeMetricTypes(row.homeMetricTypes),
      isConfigured: row.isConfigured,
    );
  }

  Future<bool> isOnboarded() async {
    final profile = await getUserProfile();
    return profile != null && profile.isConfigured;
  }

  Future<AppSettingsRow?> _settings() async {
    return (_db.select(_db.appSettings)
          ..where((t) => t.id.equals(_settingsId) & t.deletedAt.isNull()))
        .getSingleOrNull();
  }

  Future<void> _updateSettings({
    Value<String?> apiKey = const Value.absent(),
    Value<String> aiModel = const Value.absent(),
    Value<String?> fallbackModel = const Value.absent(),
    Value<String> provider = const Value.absent(),
    Value<String?> customBaseUrl = const Value.absent(),
    Value<String?> language = const Value.absent(),
    Value<int> restSeconds = const Value.absent(),
    Value<bool> restVibration = const Value.absent(),
    Value<String> restSound = const Value.absent(),
    Value<String> workoutCategory = const Value.absent(),
    Value<String?> nutritionistInstructions = const Value.absent(),
    Value<String?> trainerInstructions = const Value.absent(),
    Value<bool> healthSyncEnabled = const Value.absent(),
    Value<int?> healthLastSyncAt = const Value.absent(),
    Value<String?> healthLastSyncError = const Value.absent(),
  }) async {
    final audit = await _audit();
    final existing = await _settings();

    final nextApiKey = apiKey.present ? apiKey.value : existing?.apiKey;
    final nextAiModel = aiModel.present
        ? aiModel.value
        : (existing?.aiModel ?? kDefaultAiModel);
    final nextFallbackModel = fallbackModel.present
        ? fallbackModel.value
        : (existing?.fallbackModel ?? kDefaultFallbackModel);
    final nextProvider = provider.present
        ? provider.value
        : (existing?.provider ?? 'openrouter');
    final nextCustomBaseUrl = customBaseUrl.present
        ? customBaseUrl.value
        : existing?.customBaseUrl;
    final nextLanguage = language.present ? language.value : existing?.language;
    final nextRestSeconds = restSeconds.present
        ? restSeconds.value
        : (existing?.restSeconds ?? 60);
    final nextRestVibration = restVibration.present
        ? restVibration.value
        : (existing?.restVibration ?? true);
    final nextRestSound = restSound.present
        ? restSound.value
        : (existing?.restSound ?? 'beep');
    final nextWorkoutCategory = workoutCategory.present
        ? workoutCategory.value
        : (existing?.workoutCategory ?? 'gym');
    final nextNutritionistInstructions = nutritionistInstructions.present
        ? nutritionistInstructions.value
        : existing?.nutritionistInstructions;
    final nextTrainerInstructions = trainerInstructions.present
        ? trainerInstructions.value
        : existing?.trainerInstructions;
    final nextHealthSyncEnabled = healthSyncEnabled.present
        ? healthSyncEnabled.value
        : (existing?.healthSyncEnabled ?? false);
    final nextHealthLastSyncAt = healthLastSyncAt.present
        ? healthLastSyncAt.value
        : existing?.healthLastSyncAt;
    final nextHealthLastSyncError = healthLastSyncError.present
        ? healthLastSyncError.value
        : existing?.healthLastSyncError;

    await _db
        .into(_db.appSettings)
        .insert(
          AppSettingsCompanion(
            id: const Value(_settingsId),
            apiKey: Value(nextApiKey),
            aiModel: Value(nextAiModel),
            fallbackModel: Value(nextFallbackModel),
            provider: Value(nextProvider),
            customBaseUrl: Value(nextCustomBaseUrl),
            language: Value(nextLanguage),
            restSeconds: Value(nextRestSeconds),
            restVibration: Value(nextRestVibration),
            restSound: Value(nextRestSound),
            workoutCategory: Value(nextWorkoutCategory),
            nutritionistInstructions: Value(nextNutritionistInstructions),
            trainerInstructions: Value(nextTrainerInstructions),
            healthSyncEnabled: Value(nextHealthSyncEnabled),
            healthLastSyncAt: Value(nextHealthLastSyncAt),
            healthLastSyncError: Value(nextHealthLastSyncError),
            updatedAt: Value(audit.now),
            updatedBy: Value(audit.deviceId),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  double _roundMetricValue(double value) {
    return (value * 10).roundToDouble() / 10;
  }
}
