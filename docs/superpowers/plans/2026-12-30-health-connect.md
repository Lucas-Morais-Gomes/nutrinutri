# Health Connect (dados do relógio) — Plano de Implementação

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ler calorias ativas/basais/totais, passos, FC média/repouso e sono do Health Connect (Zepp/Amazfit Bip 6), guardar por dia e usar as calorias ativas no orçamento calórico do painel.

**Architecture:** O pacote `health` (14.0.0) lê o Health Connect atrás da interface `HealthDataSource`; um `HealthDayBuilder` puro transforma pontos brutos em `DailyHealthData`; `HealthRepository` persiste em uma tabela Drift por dia (schema v9); `HealthSyncService` sincroniza os últimos 31 dias; o `DiaryService` aplica `effectiveCaloriesBurned` (maior entre ativas do relógio e treinos manuais) como fonte única de `caloriesBurned`; card no painel e tile nas configurações consomem providers Riverpod.

**Tech Stack:** Flutter 3.50 / Dart 3.14, Drift 2.31, Riverpod 3 (codegen), `health: ^14.0.0`, l10n ARB, Kotlin (`FlutterFragmentActivity`).

**Spec:** `docs/superpowers/specs/2026-12-30-health-connect-design.md`

## Global Constraints

- Android only, pt-BR + en via ARB; todo texto novo nos dois idiomas.
- Somente leitura no Health Connect; jamais pedir permissões de escrita.
- Peso fora desta versão; sono só total dormido (sem estágios na UI).
- Gasto efetivo = `max(calorias ativas do relógio, treino manual do dia)`; nunca somar; sem dado do relógio usa o manual (comportamento atual).
- Permissões parciais aceitas: sincroniza os tipos concedidos; colunas de tipos negados preservam o último valor; "sem permissão" só quando nenhum tipo concedido.
- Erro de sync preserva dados antigos; card mantém métricas + aviso inline.
- Dados de saúde ficam locais (não entram no snapshot do Google Drive); `AppSettingsRow` do Drive antigo deve continuar decodificando.
- Sem migração destrutiva: schema v9 adiciona tabela/colunas preservando dados.
- Comandos via `cmd /c "flutter ..."` com `D:\src\flutter\bin` no PATH; `flutter test`, `flutter analyze`, `dart run build_runner build --delete-conflicting-outputs`, `flutter gen-l10n`.
- Commits em pt-BR; versão final `1.6.0+13`; APK release assinado com a mesma keystore copiado para `C:\Users\lucas\Downloads\NutriNutri-1.6.0-ptBR.apk`.

## Review Focus

- Health Connect sem permissão parcial: só um tipo concedido não pode apagar colunas já salvas de outros tipos nem falhar a leitura inteira.
- Sync falhando depois de um sucesso: o card precisa mostrar as métricas antigas junto do aviso, não uma tela vazia.
- Treino manual maior que as calorias ativas do relógio: orçamento usa o manual e o card avisa, sem somar os dois.
- Sono cruzando a meia-noite: os minutos dormidos contam inteiros no dia em que a pessoa acordou, sem incluir tempo acordado.
- Snapshot do Drive gravado antes do v9: `AppSettingsRow.fromJson` não pode falhar por falta das colunas novas.

---

### Task 1: Schema v9 (tabela `health_days` + colunas em `app_settings`)

**Files:**
- Modify: `lib/core/db/app_database.dart`
- Regenerate: `lib/core/db/app_database.g.dart`
- Modify: `lib/core/services/drive_snapshot.dart` (`_parseSettings`)
- Modify: `test/app_database_migration_test.dart`, `test/app_database_migration_v7_test.dart`, `test/app_database_migration_v8_test.dart`
- Create: `test/app_database_migration_v9_test.dart`

**Interfaces:**
- Produces: tabela Drift `health_days` (`HealthDays`, data class `HealthDayRow`, companion `HealthDaysCompanion`) com colunas `id` (text PK, `yyyy-MM-dd`), `activeCalories` (real?), `basalCalories` (real?), `totalCalories` (real?), `steps` (int?), `avgHeartRate` (real?), `restingHeartRate` (real?), `sleepMinutes` (int?) + `AuditColumns`.
- Produces: `AppSettings` ganha `healthSyncEnabled` (bool default `false`), `healthLastSyncAt` (int?), `healthLastSyncError` (text?); linha gerada `AppSettingsRow`/`AppSettingsCompanion` com os campos `healthSyncEnabled`, `healthLastSyncAt`, `healthLastSyncError`.
- Produces: `AppDatabase.schemaVersion == 9`; bloco `if (from < 9)` no `onUpgrade`.

- [ ] **Step 1: Escrever testes de migração**

`test/app_database_migration_v9_test.dart`: abrir banco com schema atual, inserir `AppSettings` + uma entrada de diário, dropar `health_days` e as colunas `health_sync_enabled`, `health_last_sync_at`, `health_last_sync_error`, setar `PRAGMA user_version = 8`, fechar e reabrir; esperar `health_days` presente, `settings.healthSyncEnabled == false`, `settings.healthLastSyncAt == null`, `settings.healthLastSyncError == null`, linha de diário preservada.
Atualizar os testes de v5/v6/v7 para também droparem `health_days` e as 3 colunas de saúde ao simular o banco antigo.

- [ ] **Step 2: Rodar e ver falhar** — `flutter test test/app_database_migration_v9_test.dart` → falha (tabela/colunas ausentes).

- [ ] **Step 3: Implementar schema + migração**

Em `app_database.dart`: `@DataClassName('HealthDayRow') class HealthDays extends Table with AuditColumns { ... }`, adicionar em `tables`, `schemaVersion => 9`, bloco `if (from < 9) { await m.createTable(healthDays); await m.addColumn(appSettings, appSettings.healthSyncEnabled); await m.addColumn(appSettings, appSettings.healthLastSyncAt); await m.addColumn(appSettings, appSettings.healthLastSyncError); }`.
Regenerar: `dart run build_runner build --delete-conflicting-outputs`.
Em `drive_snapshot.dart::_parseSettings`, antes do `fromJson`, copiar o mapa e aplicar `putIfAbsent` para `healthSyncEnabled: false`, `healthLastSyncAt: null`, `healthLastSyncError: null` (compatível com snapshots antigos).

- [ ] **Step 4: Rodar testes** — `flutter test test/app_database_migration_v9_test.dart test/app_database_migration_test.dart test/app_database_migration_v7_test.dart test/app_database_migration_v8_test.dart` → PASS.

- [ ] **Step 5: Commit** — `feat: schema v9 com tabela de dados de saude`.

---

### Task 2: Domínio de saúde (métricas, dados diários, normalização, regra de gasto)

**Files:**
- Create: `lib/features/health/domain/health_metric.dart`
- Create: `lib/features/health/domain/daily_health_data.dart`
- Create: `lib/features/health/domain/energy_balance.dart`
- Create: `test/health/daily_health_data_test.dart`, `test/health/energy_balance_test.dart`

**Interfaces:**
- Produces: `enum HealthMetric { activeCalories, basalCalories, totalCalories, steps, avgHeartRate, restingHeartRate, sleepMinutes }`.
- Produces: `DateTime healthDay(DateTime d)` (meia-noite local), `String healthDayId(DateTime d)` (`yyyy-MM-dd`).
- Produces: `class DailyHealthData { const DailyHealthData({required DateTime day, double? activeCalories, double? basalCalories, double? totalCalories, int? steps, double? avgHeartRate, double? restingHeartRate, int? sleepMinutes}); bool get hasAnyData; double? get effectiveActiveCalories; DailyHealthData normalized(); double? calorieValue(HealthMetric m); }`.
- Produces: `double effectiveCaloriesBurned({required double manualBurned, DailyHealthData? watchData})`.

- [ ] **Step 1: Testes falhando** — `normalized()` deriva `active = total - basal` (clamp ≥ 0) e `total = basal + active`; `effectiveActiveCalories` deriva de `total - basal` quando `active` é nulo; `hasAnyData`; `effectiveCaloriesBurned`: sem relógio → manual; relógio com ativas menores → manual; ativas maiores → ativas; nunca soma; ativas derivadas de total−basal.
- [ ] **Step 2: Rodar e ver falhar** — `flutter test test/health/daily_health_data_test.dart test/health/energy_balance_test.dart`.
- [ ] **Step 3: Implementar** os três arquivos (regra de `effectiveCaloriesBurned` conforme assinatura).
- [ ] **Step 4: Rodar testes** → PASS.
- [ ] **Step 5: Commit** — `feat: dominio de dados de saude e regra de gasto efetivo`.

---

### Task 3: `HealthRepository` (upsert parcial por dia)

**Files:**
- Create: `lib/features/health/data/health_repository.dart`
- Create: `test/health/health_repository_test.dart`

**Interfaces:**
- Consumes: `DailyHealthData`, `healthDay`, `healthDayId`, `HealthMetric`, tabela `healthDays`.
- Produces: `class HealthRepository { HealthRepository(AppDatabase db, DeviceIdService deviceId); Future<DailyHealthData?> getDay(DateTime day); Future<Map<DateTime, DailyHealthData>> getRange(DateTime startDay, DateTime endDay); Future<void> replaceRange(DateTime startDay, DateTime endDay, List<DailyHealthData> days, {required Set<HealthMetric> written}); }`.

- [ ] **Step 1: Testes falhando** — roundtrip getDay/getRange; `replaceRange` com `written` parcial atualiza só as métricas escritas e preserva as demais; dia do intervalo ausente em `days` tem apenas as métricas de `written` zeradas (preserva as outras); linha sem nenhuma métrica é removida; dias fora do intervalo ficam intactos; valores arredondados a 1 casa (calorias/FC) e inteiros (passos/sono).
- [ ] **Step 2: Rodar e ver falhar** — `flutter test test/health/health_repository_test.dart`.
- [ ] **Step 3: Implementar** o repositório com transação por `replaceRange`, `updatedBy` do `DeviceIdService`, `updatedAt` = agora.
- [ ] **Step 4: Rodar testes** → PASS.
- [ ] **Step 5: Commit** — `feat: repositorio local de dias de saude com sync parcial`.

---

### Task 4: `HealthDayBuilder` puro + `HealthDataSource` + implementação Health Connect

**Files:**
- Create: `lib/features/health/data/health_data_source.dart`
- Create: `lib/features/health/data/health_day_builder.dart`
- Create: `lib/features/health/data/health_connect_data_source.dart`
- Modify: `pubspec.yaml` (`health: ^14.0.0`), `android/app/src/main/AndroidManifest.xml`, `android/app/src/main/kotlin/sk/popelis/nutrinutri/MainActivity.kt`
- Create: `test/health/health_day_builder_test.dart`

**Interfaces:**
- Produces: `enum HealthAvailability { available, updateRequired, unavailable }`.
- Produces: `abstract class HealthDataSource { Future<HealthAvailability> availability(); Future<Set<HealthMetric>> grantedMetrics(); Future<Set<HealthMetric>> requestPermissions(); Future<List<DailyHealthData>> readDays({required DateTime startDay, required DateTime endDay, required Set<HealthMetric> granted}); Future<void> openHealthConnectSettings(); Future<void> installOrUpdateHealthConnect(); }`.
- Produces: `List<DailyHealthData> buildHealthDays({required DateTime startDay, required DateTime endDay, required List<HealthDataPoint> intervalPoints, required List<HealthDataPoint> basalPoints, required List<HealthDataPoint> restingHeartRatePoints, required List<HealthDataPoint> sleepPoints})`.
- Produces: `class HealthConnectDataSource implements HealthDataSource` (construtor opcional `Health? health`).

- [ ] **Step 1: Testes falhando do builder** — somas por dia de `STEPS`/`ACTIVE_ENERGY_BURNED`/`TOTAL_CALORIES_BURNED`; FC média ponderada por duração no dia; basais somadas pelo dia de `dateFrom`; FC de repouso = último registro do dia; sono de sessão 23:00→07:00 creditado no dia do `dateTo` (acordar), estágios acordado não contam; estágios sem sessão caem no dia do `dateTo`; dia sem dados omitido; normalização aplicada.
- [ ] **Step 2: Rodar e ver falhar** — `flutter test test/health/health_day_builder_test.dart`.
- [ ] **Step 3: Implementar builder + interface + data source + Android**

Builder: `intervalPoints` acumula por `healthDay(dateFrom)`; `HEART_RATE` média ponderada por `(dateTo - dateFrom)`; `basalPoints` soma por `healthDay(dateFrom)`; `restingHeartRatePoints` pega o de maior `dateTo` por dia; `sleepPoints`: sessões (`SLEEP_SESSION`) agrupam estágios (`SLEEP_ASLEEP`, `SLEEP_LIGHT`, `SLEEP_DEEP`, `SLEEP_REM`, `SLEEP_UNKNOWN`) por sobreposição de intervalo e creditam `round(ms/60000)` no `healthDay(session.dateTo)`; estágios sem sessão usam `healthDay(stage.dateTo)`. Todos os dias passam por `normalized()` e só entram se `hasAnyData`.

`HealthConnectDataSource`: `configure()` uma vez; `availability()` via `getHealthConnectSdkStatus()` (Android; não-Android → unavailable); `grantedMetrics()` consulta `hasPermissions([tipoRepresentante])` por métrica (sono → `SLEEP_SESSION`); `requestPermissions()` pede leitura de `[ACTIVE_ENERGY_BURNED, BASAL_ENERGY_BURNED, TOTAL_CALORIES_BURNED, STEPS, HEART_RATE, RESTING_HEART_RATE, SLEEP_SESSION]`; `readDays` usa `getHealthIntervalDataFromTypes(interval: 86400)` para passos/calorias ativas/totais/FC (só tipos concedidos) e `getHealthDataFromTypes` para basais, FC repouso e sono (sessões + estágios), e delega ao builder; `installOrUpdateHealthConnect()` usa `installHealthConnect()`; `openHealthConnectSettings()` chama MethodChannel `sk.popelis.nutrinutri/health` método `openHealthConnectSettings`.

Android: manifest com `ACTIVITY_RECOGNITION` + `READ_ACTIVE_CALORIES_BURNED`, `READ_TOTAL_CALORIES_BURNED`, `READ_BASAL_METABOLIC_RATE`, `READ_STEPS`, `READ_HEART_RATE`, `READ_RESTING_HEART_RATE`, `READ_SLEEP`; intent-filter `androidx.health.ACTION_SHOW_PERMISSIONS_RATIONALE` na `MainActivity`; `activity-alias` `ViewPermissionUsageActivity`; `<queries>` com pacote `com.google.android.apps.healthdata` e intent da rationale. `MainActivity` passa a estender `FlutterFragmentActivity` e trata `openHealthConnectSettings` com `Intent("androidx.health.ACTION_HEALTH_CONNECT_SETTINGS")` (fallback `Settings.ACTION_APPLICATION_DETAILS_SETTINGS` do pacote Health Connect).

- [ ] **Step 4: Rodar testes + pub get** — `flutter pub get`, `flutter test test/health/health_day_builder_test.dart` → PASS; `flutter analyze` sem erros novos.
- [ ] **Step 5: Commit** — `feat: leitura do Health Connect com agregacao diaria`.

---

### Task 5: Configurações de saúde + `HealthSyncService`

**Files:**
- Modify: `lib/core/services/settings_service.dart`
- Create: `lib/features/health/application/health_sync_service.dart`
- Create: `test/health/health_sync_service_test.dart`

**Interfaces:**
- Produces (SettingsService): `saveHealthSyncEnabled(bool)`, `getHealthSyncEnabled()` (default `false`), `saveHealthLastSyncAt(int?)`, `getHealthLastSyncAt()`, `saveHealthLastSyncError(String?)`, `getHealthLastSyncError()`.
- Produces: `enum HealthSyncOutcome { synced, skippedDisabled, noPermission, unavailable, failed }`.
- Produces: `class HealthSyncService { HealthSyncService({required HealthDataSource source, required HealthRepository repository, required SettingsService settings, Clock clock = const Clock()}); Future<HealthSyncOutcome> enableAndSync(); Future<HealthSyncOutcome> syncRecent({bool manual = false}); Future<void> disable(); }`.

- [ ] **Step 1: Testes falhando** — fake `HealthDataSource` + banco em memória: desativado não lê nem pede permissão (`skippedDisabled`); automático sem permissão não pede (`noPermission`, `requestCount == 0`); manual sem permissão pede e sincroniza; permissões parciais leem só as concedidas e passam `written`; sucesso grava `healthLastSyncAt` do `Clock` e limpa erro; exceção na leitura → `failed`, grava erro, dados antigos permanecem; janela `startDay = hoje - 30`, `endDay = hoje`; `enableAndSync` indisponível → `unavailable` e continua desativado; permissão negada → `noPermission` e desativado; concedida → ativa e sincroniza; `disable` desliga mantendo dados.
- [ ] **Step 2: Rodar e ver falhar** — `flutter test test/health/health_sync_service_test.dart`.
- [ ] **Step 3: Implementar** SettingsService (novos campos em `_updateSettings` e no companion, preservando os existentes) e `HealthSyncService`.
- [ ] **Step 4: Rodar testes** → PASS.
- [ ] **Step 5: Commit** — `feat: sincronizacao dos ultimos 31 dias do Health Connect`.

---

### Task 6: Orçamento calórico usando o gasto efetivo no `DiaryService`

**Files:**
- Modify: `lib/features/diary/data/diary_service.dart`
- Create: `test/health/diary_health_balance_test.dart`

**Interfaces:**
- Consumes: `effectiveCaloriesBurned`, `HealthRepository`.
- Produces: `getDailyTotals`/`getSummary` passam a expor `manualCaloriesBurned` (soma dos exercícios) e `caloriesBurned` = gasto efetivo (`max(manual, ativas do relógio)`), sem health row = manual.

- [ ] **Step 1: Testes falhando** — exercício 400 + relógio 550 → `caloriesBurned == 550`, `manualCaloriesBurned == 400`; exercício 400 + relógio 200 → `caloriesBurned == 400`; relógio com `total=2200, basal=1700, active=null` → 500; sem linha de saúde → 400; `getDailyTotals` em intervalo aplica por dia; obtenção via `getSummary`.
- [ ] **Step 2: Rodar e ver falhar** — `flutter test test/health/diary_health_balance_test.dart test/diary_service_daily_totals_test.dart`.
- [ ] **Step 3: Implementar** acúmulo de `manualCaloriesBurned` e aplicação de `effectiveCaloriesBurned` consultando `HealthRepository(_db, _deviceId).getRange(start, end)`.
- [ ] **Step 4: Rodar testes** → PASS.
- [ ] **Step 5: Commit** — `feat: orcamento calorico usa calorias ativas do relogio com fallback manual`.

---

### Task 7: Providers Riverpod de saúde

**Files:**
- Create: `lib/features/health/application/health_providers.dart`
- Regenerate: `lib/features/health/application/health_providers.g.dart`

**Interfaces:**
- Produces: `healthDataSourceProvider` (keepAlive), `healthRepositoryProvider` (keepAlive), `healthSyncServiceProvider` (keepAlive), `healthRevisionProvider` (`Notifier<int>` com `bump()`), `healthOverviewProvider` → `Future<HealthOverview>`, `healthDayProvider(DateTime day)` → `Future<DailyHealthData?>`, `healthSyncControllerProvider` (`Notifier<HealthSyncUiState>` com `enable()`, `syncNow()`, `disable()`, `install()`, `openHealthConnect()`).
- Produces: `class HealthOverview { bool enabled; HealthAvailability availability; Set<HealthMetric> granted; int? lastSyncAtMs; String? lastError; bool get hasAnyPermission; bool get hasAllPermissions; }`.
- Produces: `class HealthSyncUiState { bool busy; }`.

- [ ] **Step 1:** Implementar providers com `@riverpod`/`@Riverpod(keepAlive: true)`; ações do controller marcam `busy`, chamam o service e fazem `bump()` em `healthRevisionProvider` no `finally`.
- [ ] **Step 2:** `dart run build_runner build --delete-conflicting-outputs`.
- [ ] **Step 3:** `flutter analyze` sem erros novos.
- [ ] **Step 4: Commit** — `feat: providers de estado e sincronizacao de saude`.

---

### Task 8: Strings l10n pt/en

**Files:**
- Modify: `lib/l10n/app_pt.arb`, `lib/l10n/app_en.arb`
- Regenerate: `lib/l10n/generated/*`

Chaves: `healthSectionTitle`, `healthCardTitle`, `healthUnavailable`, `healthUpdateRequired`, `healthInstallUpdate`, `healthDisabledBody`, `healthConnectButton`, `healthNoPermission`, `healthGrantAccess`, `healthOpenHealthConnect`, `healthNoDataForDay`, `healthSyncNow`, `healthSyncing`, `healthActiveCalories`, `healthBasalCalories`, `healthTotalCalories`, `healthSteps`, `healthAvgHeartRate`, `healthRestingHeartRate`, `healthSleep`, `healthSleepDuration` (`{hours}h {minutes}min`), `healthBudgetFromWorkout`, `healthUpdatedAt`, `healthLastSync`, `healthSyncErrorShort`, `healthSyncFailed`, `healthEnableDenied`, `healthPartialPermissions` (`{count} de {total}`), `healthCompletePermissions`, `healthCompletePermissionsHint`, `healthPriorityHint`, `healthConnected`, `healthCardSubtitle` (opcional).

- [ ] **Step 1:** Adicionar chaves nos dois ARB (pt-BR e en) e rodar `flutter gen-l10n`.
- [ ] **Step 2:** `flutter analyze` sem erros.
- [ ] **Step 3: Commit** — `feat: textos de saude em pt-BR e ingles`.

---

### Task 9: Card de saúde no painel

**Files:**
- Create: `lib/features/health/presentation/widgets/health_summary_card.dart`
- Modify: `lib/features/dashboard/presentation/dashboard_page.dart` (layouts largo e mobile, abaixo de `DailySummarySection`)
- Create: `test/health/health_summary_card_test.dart`

**Interfaces:**
- Consumes: `healthOverviewProvider`, `healthDayProvider`, `healthSyncControllerProvider`, `dailySummaryProvider`.
- Produces: `class HealthSummaryCard extends ConsumerWidget { const HealthSummaryCard({super.key, required this.date}); final DateTime date; }`.

Estados: indisponível; precisa atualizar (botão instalar); desativado (botão conectar → `enable()`; feedback em SnackBar para `noPermission`/`failed`); ativado sem permissão (botão permitir + abrir Health Connect); ativado com dados (linhas de energia ativas/basais/totais só quando não nulas; grade de passos/FC média/FC repouso/sono; nota `healthBudgetFromWorkout` quando `manualCaloriesBurned > effectiveActiveCalories`; aviso inline + tentar novamente se `lastError != null`; rodapé com atualização e botão sincronizar; aviso de permissões parciais com completar); ativado sem dados no dia (mensagem + sincronizar, ou erro + tentar novamente se houver erro).

- [ ] **Step 1: Widget tests falhando** — estados indisponível, desativado (tap conectar chama `requestPermissions` e ativa), sem dados, com dados (valores e sono `7h 32min`), manual > ativas mostra nota, erro com dados antigos mantém métricas + aviso, permissões parciais ocultam métricas nulas e mostram contagem, botão sincronizar dispara leitura.
- [ ] **Step 2: Rodar e ver falhar** — `flutter test test/health/health_summary_card_test.dart`.
- [ ] **Step 3: Implementar** card + inserir no painel (mobile e largo, com `Gap(16)`).
- [ ] **Step 4: Rodar testes** → PASS.
- [ ] **Step 5: Commit** — `feat: card de dados do relogio no painel`.

---

### Task 10: Tile de Health Connect nas configurações

**Files:**
- Create: `lib/features/health/presentation/widgets/health_settings_tile.dart`
- Modify: `lib/features/settings/presentation/settings_page.dart` (nova seção após `WorkoutSettingsSection`)
- Create: `test/health/health_settings_tile_test.dart`

**Interfaces:**
- Consumes: `healthOverviewProvider`, `healthSyncControllerProvider`.

- [ ] **Step 1: Widget tests falhando** — indisponível / precisa atualizar (botão instalar chama `installOrUpdateHealthConnect`); desativado (switch liga → pede permissão e ativa); ativado parcial mostra `n de 7` e "Completar permissões" chama `requestPermissions`; "Sincronizar agora" chama leitura; switch desliga salva desativado mantendo dados; erro salvo aparece.
- [ ] **Step 2: Rodar e ver falhar** — `flutter test test/health/health_settings_tile_test.dart`.
- [ ] **Step 3: Implementar** tile (com `WidgetsBindingObserver` para atualizar ao retomar), textos de ajuda sobre prioridade do Zepp, última sincronização e último erro; inserir seção em `settings_page.dart`.
- [ ] **Step 4: Rodar testes** → PASS.
- [ ] **Step 5: Commit** — `feat: configuracao do Health Connect nas configuracoes`.

---

### Task 11: Sincronização automática ao abrir/retomar + liberação

**Files:**
- Modify: `lib/main.dart`
- Modify: `pubspec.yaml` (`version: 1.6.0+13`)

- [ ] **Step 1:** Em `main()`, após `restoreSession`, chamar `unawaited(container.read(healthSyncServiceProvider).syncRecent())`; em `_onResume`, após o sync do Drive, chamar o mesmo.
- [ ] **Step 2:** Subir versão para `1.6.0+13`.
- [ ] **Step 3:** `flutter test` (suíte completa) e `flutter analyze` → sem erros/avisos novos.
- [ ] **Step 4:** `flutter build apk --release`, verificar assinatura com `apksigner.bat verify --print-certs` (SHA-256 `b958061a...`) e `aapt2 dump badging` (versionCode 13, versionName 1.6.0), copiar para `C:\Users\lucas\Downloads\NutriNutri-1.6.0-ptBR.apk`.
- [ ] **Step 5: Commit** — `feat: sincronizacao automatica do Health Connect ao abrir e retomar`.
