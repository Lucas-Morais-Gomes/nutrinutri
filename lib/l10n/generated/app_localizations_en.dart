// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NutriNutri';

  @override
  String get languageSectionTitle => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get languageEnglish => 'English';

  @override
  String get languagePortuguese => 'Português (Brasil)';

  @override
  String get saveSettings => 'Save Settings';

  @override
  String get settingsSaved => 'Settings saved';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get skip => 'Skip';

  @override
  String get continueLabel => 'Continue';

  @override
  String get none => 'None';

  @override
  String get retry => 'Retry';

  @override
  String get loggingEditEntry => 'Edit Entry';

  @override
  String get loggingLogExercise => 'Log Exercise';

  @override
  String get loggingLogFood => 'Log Food';

  @override
  String get loggingSettings => 'Settings';

  @override
  String get loggingPleaseSetApiKey => 'Please set your API Key in Settings';

  @override
  String get loggingPleaseProvideTextOrImage =>
      'Please provide text or an image.';

  @override
  String loggingFailedToAddEntry(String error) {
    return 'Failed to add entry: $error';
  }

  @override
  String loggingFailedToSave(String error) {
    return 'Failed to save: $error';
  }

  @override
  String loggingFailedToDelete(String error) {
    return 'Failed to delete: $error';
  }

  @override
  String get loggingDescribeExercise => 'Describe the exercise';

  @override
  String get loggingAiPromptLabel => 'AI prompt (optional if image provided)';

  @override
  String get loggingExerciseHint => 'e.g. 30 mins running';

  @override
  String get loggingFoodHint => 'e.g. 2 eggs and toast';

  @override
  String get loggingAddEntryWithAi => 'Add Entry with AI';

  @override
  String get loggingOr => 'OR';

  @override
  String get loggingEnterManually => 'Enter Manually';

  @override
  String get loggingEntryDetails => 'Entry Details';

  @override
  String get loggingExerciseName => 'Exercise Name';

  @override
  String get loggingFoodName => 'Food Name';

  @override
  String get loggingCalories => 'Calories';

  @override
  String get loggingCaloriesBurned => 'Calories Burned';

  @override
  String get loggingDurationMin => 'Duration (min)';

  @override
  String get loggingTapToAddPhoto => 'Tap to add photo';

  @override
  String get loggingCamera => 'Camera';

  @override
  String get loggingGallery => 'Gallery';

  @override
  String get loggingIngredients => 'Ingredients';

  @override
  String loggingIngredientGrams(String name) {
    return '$name (g)';
  }

  @override
  String get loggingSelectIcon => 'Select Icon';

  @override
  String get loggingBackToAiWizard => 'Back to AI Wizard';

  @override
  String get loggingDeleteEntry => 'Delete Entry';

  @override
  String get loggingDeleteEntryConfirm =>
      'Are you sure you want to delete this entry?';

  @override
  String get loggingUpdateEntry => 'Update Entry';

  @override
  String get loggingSaveToDiary => 'Save to Diary';

  @override
  String loggingSuggestionNutrition(
    String calories,
    String protein,
    String carbs,
    String fats,
  ) {
    return '$calories cal | P:$protein C:$carbs F:$fats';
  }

  @override
  String get onboardingSetupTitle => 'Setup NutriNutri';

  @override
  String onboardingStepIndicator(String current, String total) {
    return 'Step $current of $total';
  }

  @override
  String get onboardingConnectDriveTitle => 'Connect Google Drive';

  @override
  String get onboardingConnectDriveDescription =>
      'Optional: sign in to sync your diary across devices.';

  @override
  String get onboardingSetGoalsTitle => 'Set Your Goals';

  @override
  String get onboardingSetGoalsDescription =>
      'Add your body stats and nutrition goals. Calories are auto-calculated.';

  @override
  String get onboardingConnectAiTitle => 'Connect AI Provider';

  @override
  String get onboardingConnectAiDescription =>
      'Pick your AI provider and add your API key and model settings for food analysis.';

  @override
  String get onboardingFinishSetup => 'Finish Setup';

  @override
  String onboardingLoadDefaultsError(String error) {
    return 'Could not load setup defaults: $error';
  }

  @override
  String onboardingSyncComplete(String downloaded, String uploaded) {
    return 'Sync complete: ↓$downloaded ↑$uploaded';
  }

  @override
  String onboardingSyncFailedError(String error) {
    return 'Sync failed: $error';
  }

  @override
  String onboardingConnectedAndSynced(String downloaded, String uploaded) {
    return 'Connected and synced: ↓$downloaded ↑$uploaded';
  }

  @override
  String onboardingSignInFailed(String error) {
    return 'Sign-in failed: $error';
  }

  @override
  String onboardingSignOutFailed(String error) {
    return 'Sign-out failed: $error';
  }

  @override
  String get onboardingInvalidAge => 'Please enter a valid age.';

  @override
  String get onboardingInvalidWeight => 'Please enter a valid weight.';

  @override
  String get onboardingInvalidHeight => 'Please enter a valid height.';

  @override
  String get onboardingInvalidCalorieGoal =>
      'Please enter a valid daily calorie goal.';

  @override
  String onboardingInvalidMetricGoal(String metric) {
    return 'Please enter a valid $metric goal.';
  }

  @override
  String onboardingSetupError(String error) {
    return 'Error completing setup: $error';
  }

  @override
  String get onboardingSyncBeforeSkip =>
      'Sync first, or sign out to skip Google Drive.';

  @override
  String onboardingSyncBeforeContinue(String error) {
    return 'Sync failed. Please sync before continuing: $error';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String settingsErrorSaving(String error) {
    return 'Error saving: $error';
  }

  @override
  String settingsSyncComplete(String downloaded, String uploaded) {
    return 'Sync complete: ↓$downloaded ↑$uploaded';
  }

  @override
  String settingsSyncFailed(String error) {
    return 'Sync failed: $error';
  }

  @override
  String get settingsUnsavedChanges => 'Unsaved Changes';

  @override
  String get settingsUnsavedChangesMessage =>
      'You have unsaved changes. Do you want to save them before leaving?';

  @override
  String get settingsDiscard => 'Discard';

  @override
  String get settingsSaveAndLeave => 'Save & Leave';

  @override
  String settingsFailedToLoadLicenses(String error) {
    return 'Failed to load licenses: \'$error\'.';
  }

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsOpenSourceLicenses => 'Open Source Licenses';

  @override
  String get settingsDataSynchronization => 'Data Synchronization';

  @override
  String get settingsSyncSubtitle => 'Sync your diary with Google Drive.';

  @override
  String get settingsSignInWithGoogle => 'Sign in with Google';

  @override
  String get settingsConnectedToGoogleDrive => 'Connected to Google Drive';

  @override
  String get settingsSyncing => 'Syncing...';

  @override
  String get settingsSyncNow => 'Sync Now';

  @override
  String get settingsPersonalProfile => 'Personal Profile';

  @override
  String get settingsAge => 'Age';

  @override
  String get settingsBiologicalSex => 'Biological Sex';

  @override
  String get settingsMale => 'Male';

  @override
  String get settingsFemale => 'Female';

  @override
  String get settingsWeightKg => 'Weight (kg)';

  @override
  String get settingsHeightCm => 'Height (cm)';

  @override
  String get settingsActivityLevel => 'Activity Level';

  @override
  String get settingsActivitySedentary => 'Sedentary (Office job)';

  @override
  String get settingsActivityLight => 'Light (Exercise 1-3x/week)';

  @override
  String get settingsActivityModerate => 'Moderate (Exercise 3-5x/week)';

  @override
  String get settingsActivityActive => 'Active (Exercise 6-7x/week)';

  @override
  String get settingsActivitySuperActive => 'Super Active (Physical job)';

  @override
  String get settingsDailyCalorieGoal => 'Daily Calorie Goal';

  @override
  String get settingsAutoCalculatedHelper =>
      'Auto-calculated (Maintenance - 250)';

  @override
  String get settingsMetricGoalsOptional => 'Metric Goals (Optional)';

  @override
  String settingsCouldNotOpenBrowser(String url) {
    return 'Could not open browser. Visit $url';
  }

  @override
  String settingsAccuracy(String accuracy) {
    return '$accuracy% accurate';
  }

  @override
  String get settingsAiProvider => 'AI Provider';

  @override
  String get settingsAiModel => 'AI Model';

  @override
  String get settingsCustomModelId => 'Custom Model ID (OpenRouter)';

  @override
  String get settingsModelIdExample => 'e.g. meta-llama/llama-3-70b-instruct';

  @override
  String get settingsFallbackModelOptional => 'Fallback Model (Optional)';

  @override
  String get settingsFallbackModelHelper => 'Used if the primary model fails';

  @override
  String get settingsCustomFallbackModelId =>
      'Custom Fallback Model ID (OpenRouter)';

  @override
  String get settingsModelId => 'Model ID';

  @override
  String get settingsModelIdExampleSimple => 'e.g. gpt-5.5';

  @override
  String get settingsFallbackModelIdOptional => 'Fallback Model ID (Optional)';

  @override
  String get settingsAiConfiguration => 'AI Configuration';

  @override
  String get settingsAiConfigurationDescription =>
      'This app uses an OpenAI-compatible AI provider to analyze your food. Pick a provider and supply your own API key.';

  @override
  String get settingsApiBaseUrl => 'API Base URL';

  @override
  String get settingsApiBaseUrlHint => 'https://your-host/v1';

  @override
  String get settingsApiBaseUrlHelper =>
      'OpenAI-compatible chat completions base URL';

  @override
  String settingsApiKeyForProvider(String providerName) {
    return '$providerName API Key';
  }

  @override
  String get settingsGetApiKey => 'Get API Key';

  @override
  String get settingsNutritionistInstructionsOptional =>
      'Nutritionist Instructions (Optional)';

  @override
  String get settingsNutritionistInstructionsHelper =>
      'Extra guidance for food analysis, added on top of the built-in instructions. Use it to get responses in your language, set your country, or refine how portions are estimated. Leave empty for the default.';

  @override
  String get settingsNutritionistInstructionsHint =>
      'e.g. Reply in Slovak; I live in Slovakia; estimate portions generously.';

  @override
  String get settingsTrainerInstructionsOptional =>
      'Fitness Trainer Instructions (Optional)';

  @override
  String get settingsTrainerInstructionsHelper =>
      'Extra guidance for exercise analysis, added on top of the built-in instructions. Use it to get responses in your language or refine how burned calories are estimated. Leave empty for the default.';

  @override
  String get settingsTrainerInstructionsHint =>
      'e.g. Reply in Slovak; I mostly do strength training.';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navCharts => 'Charts';

  @override
  String get navSettings => 'Settings';

  @override
  String errorWithMessage(String error) {
    return 'Error: $error';
  }

  @override
  String get dashboardAnalysisFailed => 'Analysis Failed';

  @override
  String get dashboardLogWater => 'Log Water';

  @override
  String get dashboardLogExercise => 'Log Exercise';

  @override
  String get dashboardLogFood => 'Log Food';

  @override
  String dashboardAddedWater(String amount) {
    return 'Added ${amount}ml water';
  }

  @override
  String get dashboardCaloriesToday => 'Calories Today';

  @override
  String dashboardGoalKcal(String amount) {
    return 'Goal: $amount kcal';
  }

  @override
  String dashboardBurned(String amount) {
    return '(+$amount burned)';
  }

  @override
  String get dashboardOver => 'Over';

  @override
  String get dashboardLeft => 'Left';

  @override
  String get dashboardToday => 'Today';

  @override
  String get dashboardSatFatsShort => 'Sat. Fats';

  @override
  String get dashboardNoEntries => 'No entries yet.';

  @override
  String get dashboardLogs => 'Logs';

  @override
  String get dashboardProfileNotFound => 'Profile not found';

  @override
  String get dashboardDeleteEntryTitle => 'Delete Entry';

  @override
  String get dashboardDeleteEntryContent =>
      'Are you sure you want to delete this entry?';

  @override
  String dashboardErrorLoadingEntries(String error) {
    return 'Error loading entries: $error';
  }

  @override
  String get dashboardAnalyzing => 'Analyzing with AI...';

  @override
  String get dashboardAiFailed => 'AI Analysis Failed. Tap to edit/retry.';

  @override
  String get dashboardAnalysisCancelled =>
      'Analysis Cancelled. Tap to edit/retry.';

  @override
  String dashboardEntrySubtitle(String time, String calories) {
    return '$time • $calories kcal';
  }

  @override
  String get dashboardNoGoal => 'No goal';

  @override
  String get dashboardInvalidAmount => 'Please enter a valid amount';

  @override
  String get dashboardAmountMl => 'Amount (ml)';

  @override
  String get dashboardLog => 'Log';

  @override
  String get chartsTitle => 'Charts';

  @override
  String get chartsWeek => 'Week';

  @override
  String get chartsMonth => 'Month';

  @override
  String get chartsMetric => 'Metric';

  @override
  String get chartsAverage => 'Average';

  @override
  String get chartsTotal => 'Total';

  @override
  String get chartsNoData => 'No data for this period';

  @override
  String get metricCalories => 'Calories';

  @override
  String get metricCarbs => 'Carbs';

  @override
  String get metricSugars => 'Sugars';

  @override
  String get metricFats => 'Fats';

  @override
  String get metricSaturatedFats => 'Saturated Fats';

  @override
  String get metricProtein => 'Protein';

  @override
  String get metricFiber => 'Fiber';

  @override
  String get metricSodium => 'Sodium';

  @override
  String get metricCaffeine => 'Caffeine';

  @override
  String get metricWater => 'Water';

  @override
  String get dashboardUnknownFood => 'Unknown Food';

  @override
  String get dashboardUnknownExercise => 'Unknown Exercise';

  @override
  String dashboardWaterEntry(String amount) {
    return 'Water ($amount)';
  }

  @override
  String get navWorkouts => 'Workouts';

  @override
  String get workoutsTitle => 'Workouts';

  @override
  String get workoutsToday => 'Today\'s workout';

  @override
  String get workoutsAll => 'All workout sheets';

  @override
  String get workoutsModeGym => 'Gym';

  @override
  String get workoutsModeCalisthenics => 'Calisthenics';

  @override
  String get workoutsEmpty => 'No sheets in this routine.';

  @override
  String get workoutsFreeSession =>
      'Free session: use the timer and finish when done.';

  @override
  String get workoutsStart => 'Start workout';

  @override
  String get workoutsResume => 'Resume workout';

  @override
  String get workoutsDiscard => 'Discard workout';

  @override
  String get workoutsActiveTitle => 'Active workout';

  @override
  String workoutsLastDone(Object date) {
    return 'Last done $date';
  }

  @override
  String get workoutsNeverDone => 'Never done';

  @override
  String workoutsExerciseCount(Object count) {
    return '$count exercises';
  }

  @override
  String workoutsSetsCount(Object count) {
    return '$count sets';
  }

  @override
  String get workoutsFinish => 'Finish workout';

  @override
  String get workoutsAbandon => 'Discard workout';

  @override
  String get workoutsAbandonConfirm =>
      'Discard this workout? Completed sets will not be saved to the diary.';

  @override
  String workoutsSet(Object number) {
    return 'Set $number';
  }

  @override
  String get workoutsReps => 'Reps';

  @override
  String get workoutsWeight => 'Weight (kg)';

  @override
  String get workoutsRest => 'Rest';

  @override
  String get workoutsRestDone => 'Rest finished';

  @override
  String get workoutsSkipRest => 'Skip';

  @override
  String get workoutsEditSet => 'Edit set';

  @override
  String get workoutsApplyAll => 'Apply to all sets';

  @override
  String get workoutsUndoEdit => 'Undo';

  @override
  String get workoutsSave => 'Save';

  @override
  String get workoutsCompleteAll => 'Complete all';

  @override
  String workoutsSetDone(Object done, Object total) {
    return '$done of $total sets';
  }

  @override
  String get workoutsFinishSummary => 'Workout summary';

  @override
  String get workoutsElapsed => 'Total time';

  @override
  String get workoutsCalories => 'Estimated calories';

  @override
  String get workoutsSetsDone => 'Sets completed';

  @override
  String get workoutsConfirmFinish => 'Confirm';

  @override
  String workoutsCardioNote(Object minutes) {
    return 'Cardio: $minutes min after training';
  }

  @override
  String get workoutsFocus => 'Focus';

  @override
  String workoutsExerciseTime(Object seconds) {
    return '$seconds s';
  }

  @override
  String get workoutsSeconds => 'Seconds';

  @override
  String get settingsWorkouts => 'Workouts';

  @override
  String get settingsRestSeconds => 'Default rest between sets';

  @override
  String get settingsRestSecondsCustom => 'Custom…';

  @override
  String settingsRestSecondsValue(Object seconds) {
    return '$seconds s';
  }

  @override
  String get settingsRestVibration => 'Vibrate when rest ends';

  @override
  String get settingsRestSound => 'Sound when rest ends';

  @override
  String get settingsRestSoundNone => 'None';

  @override
  String get settingsRestSoundBeep => 'Beep';

  @override
  String get settingsRestSoundBell => 'Bell';

  @override
  String get settingsRestSoundSystem => 'System sound';

  @override
  String get settingsRestBackgroundHint =>
      'The rest timer notifies you even with the app closed. Allow notifications and exact alarms so it is not delayed.';

  @override
  String get settingsRestSecondsDialogTitle => 'Rest time (seconds)';

  @override
  String get settingsNotifications => 'Workout notifications';

  @override
  String get settingsNotificationsChecking => 'Checking permission…';

  @override
  String get settingsNotificationsEnabled => 'Allowed by the system';

  @override
  String get settingsNotificationsDisabled => 'Blocked by the system';

  @override
  String get settingsNotificationsAllow => 'Allow';

  @override
  String get settingsNotificationsOpenSettings => 'Open settings';

  @override
  String get settingsNotificationsHint =>
      'If the request does not appear, open the app settings and allow notifications.';

  @override
  String get settingsNotificationsExactAlarmsOff =>
      'Exact alarms are off: the alert may be delayed a few minutes.';

  @override
  String get settingsNotificationsExactAlarmsAllow => 'Turn on';

  @override
  String get settingsNotificationsBackgroundOff =>
      'Battery optimization is on: it may block the alert while the app is closed.';

  @override
  String get settingsNotificationsBackgroundAllow => 'Turn off';

  @override
  String get settingsNotificationsTest => 'Test alert';

  @override
  String get settingsNotificationsTestTitle => 'Rest alert test';

  @override
  String get settingsNotificationsTestBody =>
      'If you can see this, notifications are working.';

  @override
  String get settingsNotificationsTestSent => 'Test alert in 5 seconds.';

  @override
  String get settingsNotificationsDeniedTitle => 'Notifications blocked';

  @override
  String get settingsNotificationsDeniedBody =>
      'The system did not show the permission request. Open the app settings and allow notifications.';

  @override
  String get healthSectionTitle => 'Health Connect (watch)';

  @override
  String get healthConnectTitle => 'Health Connect';

  @override
  String get healthCardTitle => 'Watch data';

  @override
  String get healthUnavailable =>
      'Health Connect is unavailable on this device.';

  @override
  String get healthUpdateRequired =>
      'Update Health Connect to read watch data.';

  @override
  String get healthInstallUpdate => 'Install/update';

  @override
  String get healthDisabledBody =>
      'Connect Health Connect to add the watch\'s active calories to your budget and see steps, sleep and heart rate.';

  @override
  String get healthConnectButton => 'Connect Health Connect';

  @override
  String get healthNoPermission => 'No permission granted in Health Connect.';

  @override
  String get healthGrantAccess => 'Allow access';

  @override
  String get healthOpenHealthConnect => 'Open Health Connect';

  @override
  String get healthNoDataForDay => 'No watch data for this day.';

  @override
  String get healthSyncNow => 'Sync now';

  @override
  String get healthSyncing => 'Syncing…';

  @override
  String get healthActiveCalories => 'Active calories';

  @override
  String get healthBasalCalories => 'Basal calories (BMR)';

  @override
  String get healthTotalCalories => 'Total calories';

  @override
  String get healthSteps => 'Steps';

  @override
  String get healthAvgHeartRate => 'Avg HR';

  @override
  String get healthRestingHeartRate => 'Resting HR';

  @override
  String get healthSleep => 'Sleep';

  @override
  String healthSleepDuration(Object hours, Object minutes) {
    return '${hours}h ${minutes}min';
  }

  @override
  String healthBudgetFromWorkout(Object kcal) {
    return 'Burn in budget: $kcal kcal (manual workout, larger than the watch)';
  }

  @override
  String healthUpdatedAt(Object date) {
    return 'Updated $date';
  }

  @override
  String healthLastSync(Object date) {
    return 'Last sync: $date';
  }

  @override
  String get healthSyncErrorShort => 'Sync failed';

  @override
  String healthSyncFailed(Object error) {
    return 'Failed to sync watch data: $error';
  }

  @override
  String get healthEnableDenied => 'Health Connect permission was not granted.';

  @override
  String healthPartialPermissions(Object count, Object total) {
    return '$count of $total permissions';
  }

  @override
  String get healthCompletePermissions => 'Complete permissions';

  @override
  String get healthPriorityHint =>
      'Data comes from Health Connect. If something is missing, check that Zepp is syncing with Health Connect.';

  @override
  String get healthConnected => 'Connected';

  @override
  String get healthRetry => 'Try again';
}
