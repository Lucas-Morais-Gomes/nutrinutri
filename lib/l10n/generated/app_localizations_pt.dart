// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'NutriNutri';

  @override
  String get languageSectionTitle => 'Idioma';

  @override
  String get languageSystem => 'Padrão do sistema';

  @override
  String get languageEnglish => 'English';

  @override
  String get languagePortuguese => 'Português (Brasil)';

  @override
  String get saveSettings => 'Salvar configurações';

  @override
  String get settingsSaved => 'Configurações salvas';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get delete => 'Excluir';

  @override
  String get close => 'Fechar';

  @override
  String get back => 'Voltar';

  @override
  String get skip => 'Pular';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get none => 'Nenhum';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get loggingEditEntry => 'Editar entrada';

  @override
  String get loggingLogExercise => 'Registrar exercício';

  @override
  String get loggingLogFood => 'Registrar comida';

  @override
  String get loggingSettings => 'Configurações';

  @override
  String get loggingPleaseSetApiKey =>
      'Defina sua chave de API nas Configurações';

  @override
  String get loggingPleaseProvideTextOrImage =>
      'Informe um texto ou uma imagem.';

  @override
  String loggingFailedToAddEntry(String error) {
    return 'Falha ao adicionar entrada: $error';
  }

  @override
  String loggingFailedToSave(String error) {
    return 'Falha ao salvar: $error';
  }

  @override
  String loggingFailedToDelete(String error) {
    return 'Falha ao excluir: $error';
  }

  @override
  String get loggingDescribeExercise => 'Descreva o exercício';

  @override
  String get loggingAiPromptLabel => 'Prompt de IA (opcional se houver imagem)';

  @override
  String get loggingExerciseHint => 'ex.: 30 min correndo';

  @override
  String get loggingFoodHint => 'ex.: 2 ovos e torrada';

  @override
  String get loggingAddEntryWithAi => 'Adicionar entrada com IA';

  @override
  String get loggingOr => 'OU';

  @override
  String get loggingEnterManually => 'Inserir manualmente';

  @override
  String get loggingEntryDetails => 'Detalhes da entrada';

  @override
  String get loggingExerciseName => 'Nome do exercício';

  @override
  String get loggingFoodName => 'Nome da comida';

  @override
  String get loggingCalories => 'Calorias';

  @override
  String get loggingCaloriesBurned => 'Calorias queimadas';

  @override
  String get loggingDurationMin => 'Duração (min)';

  @override
  String get loggingTapToAddPhoto => 'Toque para adicionar foto';

  @override
  String get loggingCamera => 'Câmera';

  @override
  String get loggingGallery => 'Galeria';

  @override
  String get loggingIngredients => 'Ingredientes';

  @override
  String loggingIngredientGrams(String name) {
    return '$name (g)';
  }

  @override
  String get loggingSelectIcon => 'Selecionar ícone';

  @override
  String get loggingBackToAiWizard => 'Voltar ao assistente de IA';

  @override
  String get loggingDeleteEntry => 'Excluir entrada';

  @override
  String get loggingDeleteEntryConfirm =>
      'Tem certeza de que deseja excluir esta entrada?';

  @override
  String get loggingUpdateEntry => 'Atualizar entrada';

  @override
  String get loggingSaveToDiary => 'Salvar no diário';

  @override
  String loggingSuggestionNutrition(
    String calories,
    String protein,
    String carbs,
    String fats,
  ) {
    return '$calories cal | P:$protein C:$carbs G:$fats';
  }

  @override
  String get onboardingSetupTitle => 'Configurar NutriNutri';

  @override
  String onboardingStepIndicator(String current, String total) {
    return 'Etapa $current de $total';
  }

  @override
  String get onboardingConnectDriveTitle => 'Conectar o Google Drive';

  @override
  String get onboardingConnectDriveDescription =>
      'Opcional: entre para sincronizar seu diário entre dispositivos.';

  @override
  String get onboardingSetGoalsTitle => 'Defina suas metas';

  @override
  String get onboardingSetGoalsDescription =>
      'Adicione suas medidas corporais e metas nutricionais. As calorias são calculadas automaticamente.';

  @override
  String get onboardingConnectAiTitle => 'Conectar provedor de IA';

  @override
  String get onboardingConnectAiDescription =>
      'Escolha seu provedor de IA e adicione sua chave de API e as configurações do modelo para análise de alimentos.';

  @override
  String get onboardingFinishSetup => 'Concluir configuração';

  @override
  String onboardingLoadDefaultsError(String error) {
    return 'Não foi possível carregar os padrões de configuração: $error';
  }

  @override
  String onboardingSyncComplete(String downloaded, String uploaded) {
    return 'Sincronização concluída: ↓$downloaded ↑$uploaded';
  }

  @override
  String onboardingSyncFailedError(String error) {
    return 'Falha na sincronização: $error';
  }

  @override
  String onboardingConnectedAndSynced(String downloaded, String uploaded) {
    return 'Conectado e sincronizado: ↓$downloaded ↑$uploaded';
  }

  @override
  String onboardingSignInFailed(String error) {
    return 'Falha ao entrar: $error';
  }

  @override
  String onboardingSignOutFailed(String error) {
    return 'Falha ao sair: $error';
  }

  @override
  String get onboardingInvalidAge => 'Informe uma idade válida.';

  @override
  String get onboardingInvalidWeight => 'Informe um peso válido.';

  @override
  String get onboardingInvalidHeight => 'Informe uma altura válida.';

  @override
  String get onboardingInvalidCalorieGoal =>
      'Informe uma meta diária de calorias válida.';

  @override
  String onboardingInvalidMetricGoal(String metric) {
    return 'Informe uma meta válida de $metric.';
  }

  @override
  String onboardingSetupError(String error) {
    return 'Erro ao concluir a configuração: $error';
  }

  @override
  String get onboardingSyncBeforeSkip =>
      'Sincronize primeiro ou saia para pular o Google Drive.';

  @override
  String onboardingSyncBeforeContinue(String error) {
    return 'Falha na sincronização. Sincronize antes de continuar: $error';
  }

  @override
  String get settingsTitle => 'Configurações';

  @override
  String settingsErrorSaving(String error) {
    return 'Erro ao salvar: $error';
  }

  @override
  String settingsSyncComplete(String downloaded, String uploaded) {
    return 'Sincronização concluída: ↓$downloaded ↑$uploaded';
  }

  @override
  String settingsSyncFailed(String error) {
    return 'Falha na sincronização: $error';
  }

  @override
  String get settingsUnsavedChanges => 'Alterações não salvas';

  @override
  String get settingsUnsavedChangesMessage =>
      'Você tem alterações não salvas. Deseja salvá-las antes de sair?';

  @override
  String get settingsDiscard => 'Descartar';

  @override
  String get settingsSaveAndLeave => 'Salvar e sair';

  @override
  String settingsFailedToLoadLicenses(String error) {
    return 'Falha ao carregar as licenças: \'$error\'.';
  }

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get settingsOpenSourceLicenses => 'Licenças de código aberto';

  @override
  String get settingsDataSynchronization => 'Sincronização de dados';

  @override
  String get settingsSyncSubtitle =>
      'Sincronize seu diário com o Google Drive.';

  @override
  String get settingsSignInWithGoogle => 'Entrar com o Google';

  @override
  String get settingsConnectedToGoogleDrive => 'Conectado ao Google Drive';

  @override
  String get settingsSyncing => 'Sincronizando...';

  @override
  String get settingsSyncNow => 'Sincronizar agora';

  @override
  String get settingsPersonalProfile => 'Perfil pessoal';

  @override
  String get settingsAge => 'Idade';

  @override
  String get settingsBiologicalSex => 'Sexo biológico';

  @override
  String get settingsMale => 'Masculino';

  @override
  String get settingsFemale => 'Feminino';

  @override
  String get settingsWeightKg => 'Peso (kg)';

  @override
  String get settingsHeightCm => 'Altura (cm)';

  @override
  String get settingsActivityLevel => 'Nível de atividade';

  @override
  String get settingsActivitySedentary => 'Sedentário (trabalho de escritório)';

  @override
  String get settingsActivityLight => 'Leve (exercício 1 a 3x/semana)';

  @override
  String get settingsActivityModerate => 'Moderado (exercício 3 a 5x/semana)';

  @override
  String get settingsActivityActive => 'Ativo (exercício 6 a 7x/semana)';

  @override
  String get settingsActivitySuperActive => 'Muito ativo (trabalho físico)';

  @override
  String get settingsDailyCalorieGoal => 'Meta diária de calorias';

  @override
  String get settingsAutoCalculatedHelper =>
      'Calculado automaticamente (manutenção - 250)';

  @override
  String get settingsMetricGoalsOptional => 'Metas de nutrientes (opcional)';

  @override
  String settingsCouldNotOpenBrowser(String url) {
    return 'Não foi possível abrir o navegador. Acesse $url';
  }

  @override
  String settingsAccuracy(String accuracy) {
    return '$accuracy% de precisão';
  }

  @override
  String get settingsAiProvider => 'Provedor de IA';

  @override
  String get settingsAiModel => 'Modelo de IA';

  @override
  String get settingsCustomModelId => 'ID do modelo personalizado (OpenRouter)';

  @override
  String get settingsModelIdExample => 'ex.: meta-llama/llama-3-70b-instruct';

  @override
  String get settingsFallbackModelOptional => 'Modelo reserva (opcional)';

  @override
  String get settingsFallbackModelHelper =>
      'Usado se o modelo principal falhar';

  @override
  String get settingsCustomFallbackModelId =>
      'ID do modelo reserva personalizado (OpenRouter)';

  @override
  String get settingsModelId => 'ID do modelo';

  @override
  String get settingsModelIdExampleSimple => 'ex.: gpt-5.5';

  @override
  String get settingsFallbackModelIdOptional =>
      'ID do modelo reserva (opcional)';

  @override
  String get settingsAiConfiguration => 'Configuração de IA';

  @override
  String get settingsAiConfigurationDescription =>
      'Este app usa um provedor de IA compatível com OpenAI para analisar seus alimentos. Escolha um provedor e informe sua própria chave de API.';

  @override
  String get settingsApiBaseUrl => 'URL base da API';

  @override
  String get settingsApiBaseUrlHint => 'https://seu-host/v1';

  @override
  String get settingsApiBaseUrlHelper =>
      'URL base compatível com OpenAI para chat completions';

  @override
  String settingsApiKeyForProvider(String providerName) {
    return 'Chave de API do provedor $providerName';
  }

  @override
  String get settingsGetApiKey => 'Obter chave de API';

  @override
  String get settingsNutritionistInstructionsOptional =>
      'Instruções do nutricionista (opcional)';

  @override
  String get settingsNutritionistInstructionsHelper =>
      'Orientações extras para a análise dos alimentos, somadas às instruções integradas. Use para receber respostas no seu idioma, definir seu país ou refinar a estimativa das porções. Deixe em branco para usar o padrão.';

  @override
  String get settingsNutritionistInstructionsHint =>
      'ex.: Responda em português; moro no Brasil; estime as porções com generosidade.';

  @override
  String get settingsTrainerInstructionsOptional =>
      'Instruções do personal trainer (opcional)';

  @override
  String get settingsTrainerInstructionsHelper =>
      'Orientações extras para a análise de exercícios, somadas às instruções integradas. Use para receber respostas no seu idioma ou refinar a estimativa de calorias queimadas. Deixe em branco para usar o padrão.';

  @override
  String get settingsTrainerInstructionsHint =>
      'ex.: Responda em português; faço principalmente treino de força.';

  @override
  String get navDashboard => 'Painel';

  @override
  String get navCharts => 'Gráficos';

  @override
  String get navSettings => 'Configurações';

  @override
  String errorWithMessage(String error) {
    return 'Erro: $error';
  }

  @override
  String get dashboardAnalysisFailed => 'Falha na análise';

  @override
  String get dashboardLogWater => 'Registrar água';

  @override
  String get dashboardLogExercise => 'Registrar exercício';

  @override
  String get dashboardLogFood => 'Registrar refeição';

  @override
  String dashboardAddedWater(String amount) {
    return '$amount ml de água registrados';
  }

  @override
  String get dashboardCaloriesToday => 'Calorias de hoje';

  @override
  String dashboardGoalKcal(String amount) {
    return 'Meta: $amount kcal';
  }

  @override
  String dashboardBurned(String amount) {
    return '(+$amount gastas)';
  }

  @override
  String get dashboardOver => 'Acima';

  @override
  String get dashboardLeft => 'Restam';

  @override
  String get dashboardToday => 'Hoje';

  @override
  String get dashboardSatFatsShort => 'Gord. sat.';

  @override
  String get dashboardNoEntries => 'Nenhum registro ainda.';

  @override
  String get dashboardLogs => 'Registros';

  @override
  String get dashboardProfileNotFound => 'Perfil não encontrado';

  @override
  String get dashboardDeleteEntryTitle => 'Excluir registro';

  @override
  String get dashboardDeleteEntryContent =>
      'Tem certeza de que deseja excluir este registro?';

  @override
  String dashboardErrorLoadingEntries(String error) {
    return 'Erro ao carregar registros: $error';
  }

  @override
  String get dashboardAnalyzing => 'Analisando com IA...';

  @override
  String get dashboardAiFailed =>
      'Falha na análise da IA. Toque para editar/tentar de novo.';

  @override
  String get dashboardAnalysisCancelled =>
      'Análise cancelada. Toque para editar/tentar de novo.';

  @override
  String dashboardEntrySubtitle(String time, String calories) {
    return '$time • $calories kcal';
  }

  @override
  String get dashboardNoGoal => 'Sem meta';

  @override
  String get dashboardInvalidAmount => 'Digite uma quantidade válida';

  @override
  String get dashboardAmountMl => 'Quantidade (ml)';

  @override
  String get dashboardLog => 'Registrar';

  @override
  String get chartsTitle => 'Gráficos';

  @override
  String get chartsWeek => 'Semana';

  @override
  String get chartsMonth => 'Mês';

  @override
  String get chartsMetric => 'Métrica';

  @override
  String get chartsAverage => 'Média';

  @override
  String get chartsTotal => 'Total';

  @override
  String get chartsNoData => 'Sem dados para este período';

  @override
  String get metricCalories => 'Calorias';

  @override
  String get metricCarbs => 'Carboidratos';

  @override
  String get metricSugars => 'Açúcares';

  @override
  String get metricFats => 'Gorduras';

  @override
  String get metricSaturatedFats => 'Gorduras saturadas';

  @override
  String get metricProtein => 'Proteínas';

  @override
  String get metricFiber => 'Fibras';

  @override
  String get metricSodium => 'Sódio';

  @override
  String get metricCaffeine => 'Cafeína';

  @override
  String get metricWater => 'Água';

  @override
  String get dashboardUnknownFood => 'Alimento desconhecido';

  @override
  String get dashboardUnknownExercise => 'Exercício desconhecido';

  @override
  String dashboardWaterEntry(String amount) {
    return 'Água ($amount)';
  }

  @override
  String get navWorkouts => 'Treinos';

  @override
  String get workoutsTitle => 'Treinos';

  @override
  String get workoutsToday => 'Treino de hoje';

  @override
  String get workoutsAll => 'Todas as fichas';

  @override
  String get workoutsModeGym => 'Academia';

  @override
  String get workoutsModeCalisthenics => 'Calistenia';

  @override
  String get workoutsEmpty => 'Nenhuma ficha nesta rotina.';

  @override
  String get workoutsFreeSession =>
      'Sessão livre: use o cronômetro e finalize ao terminar.';

  @override
  String get workoutsStart => 'Iniciar treino';

  @override
  String get workoutsResume => 'Retomar treino';

  @override
  String get workoutsDiscard => 'Descartar treino';

  @override
  String get workoutsActiveTitle => 'Treino ativo';

  @override
  String workoutsLastDone(Object date) {
    return 'Última execução $date';
  }

  @override
  String get workoutsNeverDone => 'Nunca executada';

  @override
  String workoutsExerciseCount(Object count) {
    return '$count exercícios';
  }

  @override
  String workoutsSetsCount(Object count) {
    return '$count séries';
  }

  @override
  String get workoutsFinish => 'Finalizar treino';

  @override
  String get workoutsAbandon => 'Descartar treino';

  @override
  String get workoutsAbandonConfirm =>
      'Descartar este treino? As séries concluídas não serão registradas no diário.';

  @override
  String workoutsSet(Object number) {
    return 'Série $number';
  }

  @override
  String get workoutsReps => 'Repetições';

  @override
  String get workoutsWeight => 'Carga (kg)';

  @override
  String get workoutsRest => 'Descanso';

  @override
  String get workoutsRestDone => 'Descanso concluído';

  @override
  String get workoutsSkipRest => 'Pular';

  @override
  String get workoutsEditSet => 'Editar série';

  @override
  String get workoutsApplyAll => 'Aplicar a todas';

  @override
  String get workoutsUndoEdit => 'Desfazer';

  @override
  String get workoutsSave => 'Salvar';

  @override
  String get workoutsCompleteAll => 'Concluir todos';

  @override
  String workoutsSetDone(Object done, Object total) {
    return '$done de $total séries';
  }

  @override
  String get workoutsFinishSummary => 'Resumo do treino';

  @override
  String get workoutsElapsed => 'Tempo total';

  @override
  String get workoutsCalories => 'Calorias estimadas';

  @override
  String get workoutsSetsDone => 'Séries concluídas';

  @override
  String get workoutsConfirmFinish => 'Confirmar';

  @override
  String workoutsCardioNote(Object minutes) {
    return 'Cardio: $minutes min após o treino';
  }

  @override
  String get workoutsFocus => 'Foco';

  @override
  String workoutsExerciseTime(Object seconds) {
    return '$seconds s';
  }

  @override
  String get workoutsSeconds => 'Segundos';

  @override
  String get settingsWorkouts => 'Treinos';

  @override
  String get settingsRestSeconds => 'Descanso padrão entre séries';

  @override
  String get settingsRestSecondsCustom => 'Personalizado…';

  @override
  String settingsRestSecondsValue(Object seconds) {
    return '$seconds s';
  }

  @override
  String get settingsRestVibration => 'Vibrar ao fim do descanso';

  @override
  String get settingsRestSound => 'Som ao fim do descanso';

  @override
  String get settingsRestSoundNone => 'Nenhum';

  @override
  String get settingsRestSoundBeep => 'Beep';

  @override
  String get settingsRestSoundBell => 'Sino';

  @override
  String get settingsRestSoundSystem => 'Som do sistema';

  @override
  String get settingsRestBackgroundHint =>
      'O descanso avisa mesmo com o app fechado. Permitir notificações e alarmes exatos evita atrasos.';

  @override
  String get settingsRestSecondsDialogTitle => 'Tempo de descanso (segundos)';

  @override
  String get settingsNotifications => 'Notificações do treino';

  @override
  String get settingsNotificationsChecking => 'Verificando permissão…';

  @override
  String get settingsNotificationsEnabled => 'Permitidas pelo sistema';

  @override
  String get settingsNotificationsDisabled => 'Bloqueadas pelo sistema';

  @override
  String get settingsNotificationsAllow => 'Permitir';

  @override
  String get settingsNotificationsOpenSettings => 'Abrir configurações';

  @override
  String get settingsNotificationsHint =>
      'Se o pedido não aparecer, abra as configurações do app e ative as notificações.';

  @override
  String get settingsNotificationsExactAlarmsOff =>
      'Alarmes exatos desativados: o aviso pode atrasar alguns minutos.';

  @override
  String get settingsNotificationsExactAlarmsAllow => 'Ativar';

  @override
  String get settingsNotificationsBackgroundOff =>
      'Otimização de bateria ativa: pode bloquear o aviso com o app fechado.';

  @override
  String get settingsNotificationsBackgroundAllow => 'Desativar';

  @override
  String get settingsNotificationsTest => 'Testar aviso';

  @override
  String get settingsNotificationsTestTitle => 'Teste do aviso de descanso';

  @override
  String get settingsNotificationsTestBody =>
      'Se você está vendo isto, as notificações estão funcionando.';

  @override
  String get settingsNotificationsTestSent => 'Aviso de teste em 5 segundos.';

  @override
  String get settingsNotificationsDeniedTitle => 'Notificações bloqueadas';

  @override
  String get settingsNotificationsDeniedBody =>
      'O sistema não mostrou o pedido de permissão. Abra as configurações do app e permita as notificações.';

  @override
  String get healthSectionTitle => 'Health Connect (relógio)';

  @override
  String get healthConnectTitle => 'Health Connect';

  @override
  String get healthCardTitle => 'Dados do relógio';

  @override
  String get healthUnavailable => 'Health Connect indisponível neste aparelho.';

  @override
  String get healthUpdateRequired =>
      'Atualize o Health Connect para ler os dados do relógio.';

  @override
  String get healthInstallUpdate => 'Instalar/atualizar';

  @override
  String get healthDisabledBody =>
      'Conecte o Health Connect para somar as calorias ativas do relógio e ver passos, sono e frequência cardíaca.';

  @override
  String get healthConnectButton => 'Conectar Health Connect';

  @override
  String get healthNoPermission =>
      'Nenhuma permissão concedida no Health Connect.';

  @override
  String get healthGrantAccess => 'Permitir acesso';

  @override
  String get healthOpenHealthConnect => 'Abrir Health Connect';

  @override
  String get healthNoDataForDay => 'Sem dados do relógio neste dia.';

  @override
  String get healthSyncNow => 'Sincronizar agora';

  @override
  String get healthSyncing => 'Sincronizando…';

  @override
  String get healthActiveCalories => 'Calorias ativas';

  @override
  String get healthBasalCalories => 'Calorias basais (TMB)';

  @override
  String get healthTotalCalories => 'Calorias totais';

  @override
  String get healthSteps => 'Passos';

  @override
  String get healthAvgHeartRate => 'FC média';

  @override
  String get healthRestingHeartRate => 'FC em repouso';

  @override
  String get healthSleep => 'Sono';

  @override
  String healthSleepDuration(Object hours, Object minutes) {
    return '${hours}h ${minutes}min';
  }

  @override
  String healthBudgetFromWorkout(Object kcal) {
    return 'Gasto no orçamento: $kcal kcal (treino manual, maior que o relógio)';
  }

  @override
  String healthUpdatedAt(Object date) {
    return 'Atualizado em $date';
  }

  @override
  String healthLastSync(Object date) {
    return 'Última sincronização: $date';
  }

  @override
  String get healthSyncErrorShort => 'Falha ao sincronizar';

  @override
  String healthSyncFailed(Object error) {
    return 'Falha ao sincronizar dados do relógio: $error';
  }

  @override
  String get healthEnableDenied => 'Permissão do Health Connect não concedida.';

  @override
  String healthPartialPermissions(Object count, Object total) {
    return '$count de $total permissões';
  }

  @override
  String get healthCompletePermissions => 'Completar permissões';

  @override
  String get healthPriorityHint =>
      'Os dados vêm do Health Connect. Se faltar algo, verifique se o Zepp está sincronizando com o Health Connect.';

  @override
  String get healthConnected => 'Conectado';

  @override
  String get healthRetry => 'Tentar novamente';
}
