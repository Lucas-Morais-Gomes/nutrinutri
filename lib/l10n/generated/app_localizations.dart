import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'NutriNutri'**
  String get appTitle;

  /// No description provided for @languageSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSectionTitle;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languagePortuguese.
  ///
  /// In en, this message translates to:
  /// **'Português (Brasil)'**
  String get languagePortuguese;

  /// No description provided for @saveSettings.
  ///
  /// In en, this message translates to:
  /// **'Save Settings'**
  String get saveSettings;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get settingsSaved;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loggingEditEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit Entry'**
  String get loggingEditEntry;

  /// No description provided for @loggingLogExercise.
  ///
  /// In en, this message translates to:
  /// **'Log Exercise'**
  String get loggingLogExercise;

  /// No description provided for @loggingLogFood.
  ///
  /// In en, this message translates to:
  /// **'Log Food'**
  String get loggingLogFood;

  /// No description provided for @loggingSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get loggingSettings;

  /// No description provided for @loggingPleaseSetApiKey.
  ///
  /// In en, this message translates to:
  /// **'Please set your API Key in Settings'**
  String get loggingPleaseSetApiKey;

  /// No description provided for @loggingPleaseProvideTextOrImage.
  ///
  /// In en, this message translates to:
  /// **'Please provide text or an image.'**
  String get loggingPleaseProvideTextOrImage;

  /// No description provided for @loggingFailedToAddEntry.
  ///
  /// In en, this message translates to:
  /// **'Failed to add entry: {error}'**
  String loggingFailedToAddEntry(String error);

  /// No description provided for @loggingFailedToSave.
  ///
  /// In en, this message translates to:
  /// **'Failed to save: {error}'**
  String loggingFailedToSave(String error);

  /// No description provided for @loggingFailedToDelete.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete: {error}'**
  String loggingFailedToDelete(String error);

  /// No description provided for @loggingDescribeExercise.
  ///
  /// In en, this message translates to:
  /// **'Describe the exercise'**
  String get loggingDescribeExercise;

  /// No description provided for @loggingAiPromptLabel.
  ///
  /// In en, this message translates to:
  /// **'AI prompt (optional if image provided)'**
  String get loggingAiPromptLabel;

  /// No description provided for @loggingExerciseHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 30 mins running'**
  String get loggingExerciseHint;

  /// No description provided for @loggingFoodHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2 eggs and toast'**
  String get loggingFoodHint;

  /// No description provided for @loggingAddEntryWithAi.
  ///
  /// In en, this message translates to:
  /// **'Add Entry with AI'**
  String get loggingAddEntryWithAi;

  /// No description provided for @loggingOr.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get loggingOr;

  /// No description provided for @loggingEnterManually.
  ///
  /// In en, this message translates to:
  /// **'Enter Manually'**
  String get loggingEnterManually;

  /// No description provided for @loggingEntryDetails.
  ///
  /// In en, this message translates to:
  /// **'Entry Details'**
  String get loggingEntryDetails;

  /// No description provided for @loggingExerciseName.
  ///
  /// In en, this message translates to:
  /// **'Exercise Name'**
  String get loggingExerciseName;

  /// No description provided for @loggingFoodName.
  ///
  /// In en, this message translates to:
  /// **'Food Name'**
  String get loggingFoodName;

  /// No description provided for @loggingCalories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get loggingCalories;

  /// No description provided for @loggingCaloriesBurned.
  ///
  /// In en, this message translates to:
  /// **'Calories Burned'**
  String get loggingCaloriesBurned;

  /// No description provided for @loggingDurationMin.
  ///
  /// In en, this message translates to:
  /// **'Duration (min)'**
  String get loggingDurationMin;

  /// No description provided for @loggingTapToAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap to add photo'**
  String get loggingTapToAddPhoto;

  /// No description provided for @loggingCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get loggingCamera;

  /// No description provided for @loggingGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get loggingGallery;

  /// No description provided for @loggingIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get loggingIngredients;

  /// No description provided for @loggingIngredientGrams.
  ///
  /// In en, this message translates to:
  /// **'{name} (g)'**
  String loggingIngredientGrams(String name);

  /// No description provided for @loggingSelectIcon.
  ///
  /// In en, this message translates to:
  /// **'Select Icon'**
  String get loggingSelectIcon;

  /// No description provided for @loggingBackToAiWizard.
  ///
  /// In en, this message translates to:
  /// **'Back to AI Wizard'**
  String get loggingBackToAiWizard;

  /// No description provided for @loggingDeleteEntry.
  ///
  /// In en, this message translates to:
  /// **'Delete Entry'**
  String get loggingDeleteEntry;

  /// No description provided for @loggingDeleteEntryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this entry?'**
  String get loggingDeleteEntryConfirm;

  /// No description provided for @loggingUpdateEntry.
  ///
  /// In en, this message translates to:
  /// **'Update Entry'**
  String get loggingUpdateEntry;

  /// No description provided for @loggingSaveToDiary.
  ///
  /// In en, this message translates to:
  /// **'Save to Diary'**
  String get loggingSaveToDiary;

  /// No description provided for @loggingSuggestionNutrition.
  ///
  /// In en, this message translates to:
  /// **'{calories} cal | P:{protein} C:{carbs} F:{fats}'**
  String loggingSuggestionNutrition(
    String calories,
    String protein,
    String carbs,
    String fats,
  );

  /// No description provided for @onboardingSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Setup NutriNutri'**
  String get onboardingSetupTitle;

  /// No description provided for @onboardingStepIndicator.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String onboardingStepIndicator(String current, String total);

  /// No description provided for @onboardingConnectDriveTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Drive'**
  String get onboardingConnectDriveTitle;

  /// No description provided for @onboardingConnectDriveDescription.
  ///
  /// In en, this message translates to:
  /// **'Optional: sign in to sync your diary across devices.'**
  String get onboardingConnectDriveDescription;

  /// No description provided for @onboardingSetGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Your Goals'**
  String get onboardingSetGoalsTitle;

  /// No description provided for @onboardingSetGoalsDescription.
  ///
  /// In en, this message translates to:
  /// **'Add your body stats and nutrition goals. Calories are auto-calculated.'**
  String get onboardingSetGoalsDescription;

  /// No description provided for @onboardingConnectAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect AI Provider'**
  String get onboardingConnectAiTitle;

  /// No description provided for @onboardingConnectAiDescription.
  ///
  /// In en, this message translates to:
  /// **'Pick your AI provider and add your API key and model settings for food analysis.'**
  String get onboardingConnectAiDescription;

  /// No description provided for @onboardingFinishSetup.
  ///
  /// In en, this message translates to:
  /// **'Finish Setup'**
  String get onboardingFinishSetup;

  /// No description provided for @onboardingLoadDefaultsError.
  ///
  /// In en, this message translates to:
  /// **'Could not load setup defaults: {error}'**
  String onboardingLoadDefaultsError(String error);

  /// No description provided for @onboardingSyncComplete.
  ///
  /// In en, this message translates to:
  /// **'Sync complete: ↓{downloaded} ↑{uploaded}'**
  String onboardingSyncComplete(String downloaded, String uploaded);

  /// No description provided for @onboardingSyncFailedError.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String onboardingSyncFailedError(String error);

  /// No description provided for @onboardingConnectedAndSynced.
  ///
  /// In en, this message translates to:
  /// **'Connected and synced: ↓{downloaded} ↑{uploaded}'**
  String onboardingConnectedAndSynced(String downloaded, String uploaded);

  /// No description provided for @onboardingSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed: {error}'**
  String onboardingSignInFailed(String error);

  /// No description provided for @onboardingSignOutFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-out failed: {error}'**
  String onboardingSignOutFailed(String error);

  /// No description provided for @onboardingInvalidAge.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid age.'**
  String get onboardingInvalidAge;

  /// No description provided for @onboardingInvalidWeight.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid weight.'**
  String get onboardingInvalidWeight;

  /// No description provided for @onboardingInvalidHeight.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid height.'**
  String get onboardingInvalidHeight;

  /// No description provided for @onboardingInvalidCalorieGoal.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid daily calorie goal.'**
  String get onboardingInvalidCalorieGoal;

  /// No description provided for @onboardingInvalidMetricGoal.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid {metric} goal.'**
  String onboardingInvalidMetricGoal(String metric);

  /// No description provided for @onboardingSetupError.
  ///
  /// In en, this message translates to:
  /// **'Error completing setup: {error}'**
  String onboardingSetupError(String error);

  /// No description provided for @onboardingSyncBeforeSkip.
  ///
  /// In en, this message translates to:
  /// **'Sync first, or sign out to skip Google Drive.'**
  String get onboardingSyncBeforeSkip;

  /// No description provided for @onboardingSyncBeforeContinue.
  ///
  /// In en, this message translates to:
  /// **'Sync failed. Please sync before continuing: {error}'**
  String onboardingSyncBeforeContinue(String error);

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsErrorSaving.
  ///
  /// In en, this message translates to:
  /// **'Error saving: {error}'**
  String settingsErrorSaving(String error);

  /// No description provided for @settingsSyncComplete.
  ///
  /// In en, this message translates to:
  /// **'Sync complete: ↓{downloaded} ↑{uploaded}'**
  String settingsSyncComplete(String downloaded, String uploaded);

  /// No description provided for @settingsSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {error}'**
  String settingsSyncFailed(String error);

  /// No description provided for @settingsUnsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'Unsaved Changes'**
  String get settingsUnsavedChanges;

  /// No description provided for @settingsUnsavedChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes. Do you want to save them before leaving?'**
  String get settingsUnsavedChangesMessage;

  /// No description provided for @settingsDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get settingsDiscard;

  /// No description provided for @settingsSaveAndLeave.
  ///
  /// In en, this message translates to:
  /// **'Save & Leave'**
  String get settingsSaveAndLeave;

  /// No description provided for @settingsFailedToLoadLicenses.
  ///
  /// In en, this message translates to:
  /// **'Failed to load licenses: \'{error}\'.'**
  String settingsFailedToLoadLicenses(String error);

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsOpenSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get settingsOpenSourceLicenses;

  /// No description provided for @settingsDataSynchronization.
  ///
  /// In en, this message translates to:
  /// **'Data Synchronization'**
  String get settingsDataSynchronization;

  /// No description provided for @settingsSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sync your diary with Google Drive.'**
  String get settingsSyncSubtitle;

  /// No description provided for @settingsSignInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get settingsSignInWithGoogle;

  /// No description provided for @settingsConnectedToGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Connected to Google Drive'**
  String get settingsConnectedToGoogleDrive;

  /// No description provided for @settingsSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get settingsSyncing;

  /// No description provided for @settingsSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get settingsSyncNow;

  /// No description provided for @settingsPersonalProfile.
  ///
  /// In en, this message translates to:
  /// **'Personal Profile'**
  String get settingsPersonalProfile;

  /// No description provided for @settingsAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get settingsAge;

  /// No description provided for @settingsBiologicalSex.
  ///
  /// In en, this message translates to:
  /// **'Biological Sex'**
  String get settingsBiologicalSex;

  /// No description provided for @settingsMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get settingsMale;

  /// No description provided for @settingsFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get settingsFemale;

  /// No description provided for @settingsWeightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get settingsWeightKg;

  /// No description provided for @settingsHeightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get settingsHeightCm;

  /// No description provided for @settingsActivityLevel.
  ///
  /// In en, this message translates to:
  /// **'Activity Level'**
  String get settingsActivityLevel;

  /// No description provided for @settingsActivitySedentary.
  ///
  /// In en, this message translates to:
  /// **'Sedentary (Office job)'**
  String get settingsActivitySedentary;

  /// No description provided for @settingsActivityLight.
  ///
  /// In en, this message translates to:
  /// **'Light (Exercise 1-3x/week)'**
  String get settingsActivityLight;

  /// No description provided for @settingsActivityModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate (Exercise 3-5x/week)'**
  String get settingsActivityModerate;

  /// No description provided for @settingsActivityActive.
  ///
  /// In en, this message translates to:
  /// **'Active (Exercise 6-7x/week)'**
  String get settingsActivityActive;

  /// No description provided for @settingsActivitySuperActive.
  ///
  /// In en, this message translates to:
  /// **'Super Active (Physical job)'**
  String get settingsActivitySuperActive;

  /// No description provided for @settingsDailyCalorieGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily Calorie Goal'**
  String get settingsDailyCalorieGoal;

  /// No description provided for @settingsAutoCalculatedHelper.
  ///
  /// In en, this message translates to:
  /// **'Auto-calculated (Maintenance - 250)'**
  String get settingsAutoCalculatedHelper;

  /// No description provided for @settingsMetricGoalsOptional.
  ///
  /// In en, this message translates to:
  /// **'Metric Goals (Optional)'**
  String get settingsMetricGoalsOptional;

  /// No description provided for @settingsCouldNotOpenBrowser.
  ///
  /// In en, this message translates to:
  /// **'Could not open browser. Visit {url}'**
  String settingsCouldNotOpenBrowser(String url);

  /// No description provided for @settingsAccuracy.
  ///
  /// In en, this message translates to:
  /// **'{accuracy}% accurate'**
  String settingsAccuracy(String accuracy);

  /// No description provided for @settingsAiProvider.
  ///
  /// In en, this message translates to:
  /// **'AI Provider'**
  String get settingsAiProvider;

  /// No description provided for @settingsAiModel.
  ///
  /// In en, this message translates to:
  /// **'AI Model'**
  String get settingsAiModel;

  /// No description provided for @settingsCustomModelId.
  ///
  /// In en, this message translates to:
  /// **'Custom Model ID (OpenRouter)'**
  String get settingsCustomModelId;

  /// No description provided for @settingsModelIdExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. meta-llama/llama-3-70b-instruct'**
  String get settingsModelIdExample;

  /// No description provided for @settingsFallbackModelOptional.
  ///
  /// In en, this message translates to:
  /// **'Fallback Model (Optional)'**
  String get settingsFallbackModelOptional;

  /// No description provided for @settingsFallbackModelHelper.
  ///
  /// In en, this message translates to:
  /// **'Used if the primary model fails'**
  String get settingsFallbackModelHelper;

  /// No description provided for @settingsCustomFallbackModelId.
  ///
  /// In en, this message translates to:
  /// **'Custom Fallback Model ID (OpenRouter)'**
  String get settingsCustomFallbackModelId;

  /// No description provided for @settingsModelId.
  ///
  /// In en, this message translates to:
  /// **'Model ID'**
  String get settingsModelId;

  /// No description provided for @settingsModelIdExampleSimple.
  ///
  /// In en, this message translates to:
  /// **'e.g. gpt-5.5'**
  String get settingsModelIdExampleSimple;

  /// No description provided for @settingsFallbackModelIdOptional.
  ///
  /// In en, this message translates to:
  /// **'Fallback Model ID (Optional)'**
  String get settingsFallbackModelIdOptional;

  /// No description provided for @settingsAiConfiguration.
  ///
  /// In en, this message translates to:
  /// **'AI Configuration'**
  String get settingsAiConfiguration;

  /// No description provided for @settingsAiConfigurationDescription.
  ///
  /// In en, this message translates to:
  /// **'This app uses an OpenAI-compatible AI provider to analyze your food. Pick a provider and supply your own API key.'**
  String get settingsAiConfigurationDescription;

  /// No description provided for @settingsApiBaseUrl.
  ///
  /// In en, this message translates to:
  /// **'API Base URL'**
  String get settingsApiBaseUrl;

  /// No description provided for @settingsApiBaseUrlHint.
  ///
  /// In en, this message translates to:
  /// **'https://your-host/v1'**
  String get settingsApiBaseUrlHint;

  /// No description provided for @settingsApiBaseUrlHelper.
  ///
  /// In en, this message translates to:
  /// **'OpenAI-compatible chat completions base URL'**
  String get settingsApiBaseUrlHelper;

  /// No description provided for @settingsApiKeyForProvider.
  ///
  /// In en, this message translates to:
  /// **'{providerName} API Key'**
  String settingsApiKeyForProvider(String providerName);

  /// No description provided for @settingsGetApiKey.
  ///
  /// In en, this message translates to:
  /// **'Get API Key'**
  String get settingsGetApiKey;

  /// No description provided for @settingsNutritionistInstructionsOptional.
  ///
  /// In en, this message translates to:
  /// **'Nutritionist Instructions (Optional)'**
  String get settingsNutritionistInstructionsOptional;

  /// No description provided for @settingsNutritionistInstructionsHelper.
  ///
  /// In en, this message translates to:
  /// **'Extra guidance for food analysis, added on top of the built-in instructions. Use it to get responses in your language, set your country, or refine how portions are estimated. Leave empty for the default.'**
  String get settingsNutritionistInstructionsHelper;

  /// No description provided for @settingsNutritionistInstructionsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Reply in Slovak; I live in Slovakia; estimate portions generously.'**
  String get settingsNutritionistInstructionsHint;

  /// No description provided for @settingsTrainerInstructionsOptional.
  ///
  /// In en, this message translates to:
  /// **'Fitness Trainer Instructions (Optional)'**
  String get settingsTrainerInstructionsOptional;

  /// No description provided for @settingsTrainerInstructionsHelper.
  ///
  /// In en, this message translates to:
  /// **'Extra guidance for exercise analysis, added on top of the built-in instructions. Use it to get responses in your language or refine how burned calories are estimated. Leave empty for the default.'**
  String get settingsTrainerInstructionsHelper;

  /// No description provided for @settingsTrainerInstructionsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Reply in Slovak; I mostly do strength training.'**
  String get settingsTrainerInstructionsHint;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navCharts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get navCharts;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @errorWithMessage.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorWithMessage(String error);

  /// No description provided for @dashboardAnalysisFailed.
  ///
  /// In en, this message translates to:
  /// **'Analysis Failed'**
  String get dashboardAnalysisFailed;

  /// No description provided for @dashboardLogWater.
  ///
  /// In en, this message translates to:
  /// **'Log Water'**
  String get dashboardLogWater;

  /// No description provided for @dashboardLogExercise.
  ///
  /// In en, this message translates to:
  /// **'Log Exercise'**
  String get dashboardLogExercise;

  /// No description provided for @dashboardLogFood.
  ///
  /// In en, this message translates to:
  /// **'Log Food'**
  String get dashboardLogFood;

  /// No description provided for @dashboardAddedWater.
  ///
  /// In en, this message translates to:
  /// **'Added {amount}ml water'**
  String dashboardAddedWater(String amount);

  /// No description provided for @dashboardCaloriesToday.
  ///
  /// In en, this message translates to:
  /// **'Calories Today'**
  String get dashboardCaloriesToday;

  /// No description provided for @dashboardGoalKcal.
  ///
  /// In en, this message translates to:
  /// **'Goal: {amount} kcal'**
  String dashboardGoalKcal(String amount);

  /// No description provided for @dashboardBurned.
  ///
  /// In en, this message translates to:
  /// **'(+{amount} burned)'**
  String dashboardBurned(String amount);

  /// No description provided for @dashboardOver.
  ///
  /// In en, this message translates to:
  /// **'Over'**
  String get dashboardOver;

  /// No description provided for @dashboardLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get dashboardLeft;

  /// No description provided for @dashboardToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dashboardToday;

  /// No description provided for @dashboardSatFatsShort.
  ///
  /// In en, this message translates to:
  /// **'Sat. Fats'**
  String get dashboardSatFatsShort;

  /// No description provided for @dashboardNoEntries.
  ///
  /// In en, this message translates to:
  /// **'No entries yet.'**
  String get dashboardNoEntries;

  /// No description provided for @dashboardLogs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get dashboardLogs;

  /// No description provided for @dashboardProfileNotFound.
  ///
  /// In en, this message translates to:
  /// **'Profile not found'**
  String get dashboardProfileNotFound;

  /// No description provided for @dashboardDeleteEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Entry'**
  String get dashboardDeleteEntryTitle;

  /// No description provided for @dashboardDeleteEntryContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this entry?'**
  String get dashboardDeleteEntryContent;

  /// No description provided for @dashboardErrorLoadingEntries.
  ///
  /// In en, this message translates to:
  /// **'Error loading entries: {error}'**
  String dashboardErrorLoadingEntries(String error);

  /// No description provided for @dashboardAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing with AI...'**
  String get dashboardAnalyzing;

  /// No description provided for @dashboardAiFailed.
  ///
  /// In en, this message translates to:
  /// **'AI Analysis Failed. Tap to edit/retry.'**
  String get dashboardAiFailed;

  /// No description provided for @dashboardAnalysisCancelled.
  ///
  /// In en, this message translates to:
  /// **'Analysis Cancelled. Tap to edit/retry.'**
  String get dashboardAnalysisCancelled;

  /// No description provided for @dashboardEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'{time} • {calories} kcal'**
  String dashboardEntrySubtitle(String time, String calories);

  /// No description provided for @dashboardNoGoal.
  ///
  /// In en, this message translates to:
  /// **'No goal'**
  String get dashboardNoGoal;

  /// No description provided for @dashboardInvalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get dashboardInvalidAmount;

  /// No description provided for @dashboardAmountMl.
  ///
  /// In en, this message translates to:
  /// **'Amount (ml)'**
  String get dashboardAmountMl;

  /// No description provided for @dashboardLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get dashboardLog;

  /// No description provided for @chartsTitle.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get chartsTitle;

  /// No description provided for @chartsWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get chartsWeek;

  /// No description provided for @chartsMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get chartsMonth;

  /// No description provided for @chartsMetric.
  ///
  /// In en, this message translates to:
  /// **'Metric'**
  String get chartsMetric;

  /// No description provided for @chartsAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get chartsAverage;

  /// No description provided for @chartsTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get chartsTotal;

  /// No description provided for @chartsNoData.
  ///
  /// In en, this message translates to:
  /// **'No data for this period'**
  String get chartsNoData;

  /// No description provided for @metricCalories.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get metricCalories;

  /// No description provided for @metricCarbs.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get metricCarbs;

  /// No description provided for @metricSugars.
  ///
  /// In en, this message translates to:
  /// **'Sugars'**
  String get metricSugars;

  /// No description provided for @metricFats.
  ///
  /// In en, this message translates to:
  /// **'Fats'**
  String get metricFats;

  /// No description provided for @metricSaturatedFats.
  ///
  /// In en, this message translates to:
  /// **'Saturated Fats'**
  String get metricSaturatedFats;

  /// No description provided for @metricProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get metricProtein;

  /// No description provided for @metricFiber.
  ///
  /// In en, this message translates to:
  /// **'Fiber'**
  String get metricFiber;

  /// No description provided for @metricSodium.
  ///
  /// In en, this message translates to:
  /// **'Sodium'**
  String get metricSodium;

  /// No description provided for @metricCaffeine.
  ///
  /// In en, this message translates to:
  /// **'Caffeine'**
  String get metricCaffeine;

  /// No description provided for @metricWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get metricWater;

  /// No description provided for @dashboardUnknownFood.
  ///
  /// In en, this message translates to:
  /// **'Unknown Food'**
  String get dashboardUnknownFood;

  /// No description provided for @dashboardUnknownExercise.
  ///
  /// In en, this message translates to:
  /// **'Unknown Exercise'**
  String get dashboardUnknownExercise;

  /// No description provided for @dashboardWaterEntry.
  ///
  /// In en, this message translates to:
  /// **'Water ({amount})'**
  String dashboardWaterEntry(String amount);

  /// No description provided for @navWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get navWorkouts;

  /// No description provided for @workoutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get workoutsTitle;

  /// No description provided for @workoutsToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s workout'**
  String get workoutsToday;

  /// No description provided for @workoutsAll.
  ///
  /// In en, this message translates to:
  /// **'All workout sheets'**
  String get workoutsAll;

  /// No description provided for @workoutsModeGym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get workoutsModeGym;

  /// No description provided for @workoutsModeCalisthenics.
  ///
  /// In en, this message translates to:
  /// **'Calisthenics'**
  String get workoutsModeCalisthenics;

  /// No description provided for @workoutsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sheets in this routine.'**
  String get workoutsEmpty;

  /// No description provided for @workoutsFreeSession.
  ///
  /// In en, this message translates to:
  /// **'Free session: use the timer and finish when done.'**
  String get workoutsFreeSession;

  /// No description provided for @workoutsStart.
  ///
  /// In en, this message translates to:
  /// **'Start workout'**
  String get workoutsStart;

  /// No description provided for @workoutsResume.
  ///
  /// In en, this message translates to:
  /// **'Resume workout'**
  String get workoutsResume;

  /// No description provided for @workoutsDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard workout'**
  String get workoutsDiscard;

  /// No description provided for @workoutsActiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Active workout'**
  String get workoutsActiveTitle;

  /// No description provided for @workoutsLastDone.
  ///
  /// In en, this message translates to:
  /// **'Last done {date}'**
  String workoutsLastDone(Object date);

  /// No description provided for @workoutsNeverDone.
  ///
  /// In en, this message translates to:
  /// **'Never done'**
  String get workoutsNeverDone;

  /// No description provided for @workoutsExerciseCount.
  ///
  /// In en, this message translates to:
  /// **'{count} exercises'**
  String workoutsExerciseCount(Object count);

  /// No description provided for @workoutsSetsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} sets'**
  String workoutsSetsCount(Object count);

  /// No description provided for @workoutsFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish workout'**
  String get workoutsFinish;

  /// No description provided for @workoutsAbandon.
  ///
  /// In en, this message translates to:
  /// **'Discard workout'**
  String get workoutsAbandon;

  /// No description provided for @workoutsAbandonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Discard this workout? Completed sets will not be saved to the diary.'**
  String get workoutsAbandonConfirm;

  /// No description provided for @workoutsSet.
  ///
  /// In en, this message translates to:
  /// **'Set {number}'**
  String workoutsSet(Object number);

  /// No description provided for @workoutsReps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get workoutsReps;

  /// No description provided for @workoutsWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get workoutsWeight;

  /// No description provided for @workoutsRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get workoutsRest;

  /// No description provided for @workoutsRestDone.
  ///
  /// In en, this message translates to:
  /// **'Rest finished'**
  String get workoutsRestDone;

  /// No description provided for @workoutsSkipRest.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get workoutsSkipRest;

  /// No description provided for @workoutsEditSet.
  ///
  /// In en, this message translates to:
  /// **'Edit set'**
  String get workoutsEditSet;

  /// No description provided for @workoutsApplyAll.
  ///
  /// In en, this message translates to:
  /// **'Apply to all sets'**
  String get workoutsApplyAll;

  /// No description provided for @workoutsUndoEdit.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get workoutsUndoEdit;

  /// No description provided for @workoutsSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get workoutsSave;

  /// No description provided for @workoutsCompleteAll.
  ///
  /// In en, this message translates to:
  /// **'Complete all'**
  String get workoutsCompleteAll;

  /// No description provided for @workoutsSetDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} sets'**
  String workoutsSetDone(Object done, Object total);

  /// No description provided for @workoutsFinishSummary.
  ///
  /// In en, this message translates to:
  /// **'Workout summary'**
  String get workoutsFinishSummary;

  /// No description provided for @workoutsElapsed.
  ///
  /// In en, this message translates to:
  /// **'Total time'**
  String get workoutsElapsed;

  /// No description provided for @workoutsCalories.
  ///
  /// In en, this message translates to:
  /// **'Estimated calories'**
  String get workoutsCalories;

  /// No description provided for @workoutsSetsDone.
  ///
  /// In en, this message translates to:
  /// **'Sets completed'**
  String get workoutsSetsDone;

  /// No description provided for @workoutsConfirmFinish.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get workoutsConfirmFinish;

  /// No description provided for @workoutsCardioNote.
  ///
  /// In en, this message translates to:
  /// **'Cardio: {minutes} min after training'**
  String workoutsCardioNote(Object minutes);

  /// No description provided for @workoutsFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get workoutsFocus;

  /// No description provided for @workoutsExerciseTime.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String workoutsExerciseTime(Object seconds);

  /// No description provided for @workoutsSeconds.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get workoutsSeconds;

  /// No description provided for @settingsWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get settingsWorkouts;

  /// No description provided for @settingsRestSeconds.
  ///
  /// In en, this message translates to:
  /// **'Default rest between sets'**
  String get settingsRestSeconds;

  /// No description provided for @settingsRestSecondsCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom…'**
  String get settingsRestSecondsCustom;

  /// No description provided for @settingsRestSecondsValue.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String settingsRestSecondsValue(Object seconds);

  /// No description provided for @settingsRestVibration.
  ///
  /// In en, this message translates to:
  /// **'Vibrate when rest ends'**
  String get settingsRestVibration;

  /// No description provided for @settingsRestSound.
  ///
  /// In en, this message translates to:
  /// **'Sound when rest ends'**
  String get settingsRestSound;

  /// No description provided for @settingsRestSoundNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get settingsRestSoundNone;

  /// No description provided for @settingsRestSoundBeep.
  ///
  /// In en, this message translates to:
  /// **'Beep'**
  String get settingsRestSoundBeep;

  /// No description provided for @settingsRestSoundBell.
  ///
  /// In en, this message translates to:
  /// **'Bell'**
  String get settingsRestSoundBell;

  /// No description provided for @settingsRestSoundSystem.
  ///
  /// In en, this message translates to:
  /// **'System sound'**
  String get settingsRestSoundSystem;

  /// No description provided for @settingsRestBackgroundHint.
  ///
  /// In en, this message translates to:
  /// **'The rest timer notifies you even with the app closed. Allow notifications and exact alarms so it is not delayed.'**
  String get settingsRestBackgroundHint;

  /// No description provided for @settingsRestSecondsDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest time (seconds)'**
  String get settingsRestSecondsDialogTitle;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Workout notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsNotificationsChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking permission…'**
  String get settingsNotificationsChecking;

  /// No description provided for @settingsNotificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Allowed by the system'**
  String get settingsNotificationsEnabled;

  /// No description provided for @settingsNotificationsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Blocked by the system'**
  String get settingsNotificationsDisabled;

  /// No description provided for @settingsNotificationsAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get settingsNotificationsAllow;

  /// No description provided for @settingsNotificationsOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get settingsNotificationsOpenSettings;

  /// No description provided for @settingsNotificationsHint.
  ///
  /// In en, this message translates to:
  /// **'If the request does not appear, open the app settings and allow notifications.'**
  String get settingsNotificationsHint;

  /// No description provided for @settingsNotificationsExactAlarmsOff.
  ///
  /// In en, this message translates to:
  /// **'Exact alarms are off: the alert may be delayed a few minutes.'**
  String get settingsNotificationsExactAlarmsOff;

  /// No description provided for @settingsNotificationsExactAlarmsAllow.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get settingsNotificationsExactAlarmsAllow;

  /// No description provided for @settingsNotificationsBackgroundOff.
  ///
  /// In en, this message translates to:
  /// **'Battery optimization is on: it may block the alert while the app is closed.'**
  String get settingsNotificationsBackgroundOff;

  /// No description provided for @settingsNotificationsBackgroundAllow.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get settingsNotificationsBackgroundAllow;

  /// No description provided for @settingsNotificationsTest.
  ///
  /// In en, this message translates to:
  /// **'Test alert'**
  String get settingsNotificationsTest;

  /// No description provided for @settingsNotificationsTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest alert test'**
  String get settingsNotificationsTestTitle;

  /// No description provided for @settingsNotificationsTestBody.
  ///
  /// In en, this message translates to:
  /// **'If you can see this, notifications are working.'**
  String get settingsNotificationsTestBody;

  /// No description provided for @settingsNotificationsTestSent.
  ///
  /// In en, this message translates to:
  /// **'Test alert in 5 seconds.'**
  String get settingsNotificationsTestSent;

  /// No description provided for @settingsNotificationsDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications blocked'**
  String get settingsNotificationsDeniedTitle;

  /// No description provided for @settingsNotificationsDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'The system did not show the permission request. Open the app settings and allow notifications.'**
  String get settingsNotificationsDeniedBody;

  /// No description provided for @healthSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Connect (watch)'**
  String get healthSectionTitle;

  /// No description provided for @healthConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get healthConnectTitle;

  /// No description provided for @healthCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch data'**
  String get healthCardTitle;

  /// No description provided for @healthUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Health Connect is unavailable on this device.'**
  String get healthUnavailable;

  /// No description provided for @healthUpdateRequired.
  ///
  /// In en, this message translates to:
  /// **'Update Health Connect to read watch data.'**
  String get healthUpdateRequired;

  /// No description provided for @healthInstallUpdate.
  ///
  /// In en, this message translates to:
  /// **'Install/update'**
  String get healthInstallUpdate;

  /// No description provided for @healthDisabledBody.
  ///
  /// In en, this message translates to:
  /// **'Connect Health Connect to add the watch\'s active calories to your budget and see steps, sleep and heart rate.'**
  String get healthDisabledBody;

  /// No description provided for @healthConnectButton.
  ///
  /// In en, this message translates to:
  /// **'Connect Health Connect'**
  String get healthConnectButton;

  /// No description provided for @healthNoPermission.
  ///
  /// In en, this message translates to:
  /// **'No permission granted in Health Connect.'**
  String get healthNoPermission;

  /// No description provided for @healthGrantAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow access'**
  String get healthGrantAccess;

  /// No description provided for @healthOpenHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Open Health Connect'**
  String get healthOpenHealthConnect;

  /// No description provided for @healthNoDataForDay.
  ///
  /// In en, this message translates to:
  /// **'No watch data for this day.'**
  String get healthNoDataForDay;

  /// No description provided for @healthSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get healthSyncNow;

  /// No description provided for @healthSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get healthSyncing;

  /// No description provided for @healthActiveCalories.
  ///
  /// In en, this message translates to:
  /// **'Active calories'**
  String get healthActiveCalories;

  /// No description provided for @healthBasalCalories.
  ///
  /// In en, this message translates to:
  /// **'Basal calories (BMR)'**
  String get healthBasalCalories;

  /// No description provided for @healthTotalCalories.
  ///
  /// In en, this message translates to:
  /// **'Total calories'**
  String get healthTotalCalories;

  /// No description provided for @healthSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get healthSteps;

  /// No description provided for @healthAvgHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Avg HR'**
  String get healthAvgHeartRate;

  /// No description provided for @healthRestingHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Resting HR'**
  String get healthRestingHeartRate;

  /// No description provided for @healthSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get healthSleep;

  /// No description provided for @healthSleepDuration.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}min'**
  String healthSleepDuration(Object hours, Object minutes);

  /// No description provided for @healthBudgetFromWorkout.
  ///
  /// In en, this message translates to:
  /// **'Burn in budget: {kcal} kcal (manual workout, larger than the watch)'**
  String healthBudgetFromWorkout(Object kcal);

  /// No description provided for @healthUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated {date}'**
  String healthUpdatedAt(Object date);

  /// No description provided for @healthLastSync.
  ///
  /// In en, this message translates to:
  /// **'Last sync: {date}'**
  String healthLastSync(Object date);

  /// No description provided for @healthSyncErrorShort.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get healthSyncErrorShort;

  /// No description provided for @healthSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to sync watch data: {error}'**
  String healthSyncFailed(Object error);

  /// No description provided for @healthEnableDenied.
  ///
  /// In en, this message translates to:
  /// **'Health Connect permission was not granted.'**
  String get healthEnableDenied;

  /// No description provided for @healthPartialPermissions.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} permissions'**
  String healthPartialPermissions(Object count, Object total);

  /// No description provided for @healthCompletePermissions.
  ///
  /// In en, this message translates to:
  /// **'Complete permissions'**
  String get healthCompletePermissions;

  /// No description provided for @healthPriorityHint.
  ///
  /// In en, this message translates to:
  /// **'Data comes from Health Connect. If something is missing, check that Zepp is syncing with Health Connect.'**
  String get healthPriorityHint;

  /// No description provided for @healthConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get healthConnected;

  /// No description provided for @healthRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get healthRetry;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
