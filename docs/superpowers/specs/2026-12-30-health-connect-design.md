# Integração com Health Connect (dados do relógio) — Design

Data: 2026-12-30
Status: aguardando aprovação

## Intenção e o porquê

O usuário usa um Amazfit Bip 6 (app Zepp) que também envia dados ao Samsung
Health. Quer trazer para o NutriNutri dados medidos pelo relógio — calorias
gastas, frequência cardíaca, passos e sono — para ter uma visão mais precisa
entre o que ingere e o que gasta, sem depender só dos treinos lançados à mão.

O Zepp sincroniza 26 métricas com o **Health Connect** do Android (calorias
ativas, metabolismo basal, calorias totais, frequência cardíaca, FC de repouso,
passos, sono etc.). Ler o Health Connect cobre Zepp e Samsung Health de uma vez,
sem integrar com APIs privadas de terceiros.

## Objetivos

- Ler do Health Connect, por dia local, os dados do relógio:
  - calorias ativas (kcal)
  - calorias basais / TMB (kcal/dia)
  - calorias totais (kcal)
  - passos
  - frequência cardíaca média (bpm)
  - frequência cardíaca de repouso (bpm)
  - sono (minutos dormidos)
- Guardar esses dados localmente, uma linha por dia, de forma idempotente.
- Usar as **calorias ativas** do dia no cálculo do saldo calórico:
  `restante = meta + gastoEfetivo − consumido`, mantendo a meta configurada como
  ingestão-base (que já embute metabolismo/dia a dia).
- Quando houver dado do relógio no dia, o gasto efetivo passa a ser o das
  calorias ativas do relógio (substitui o gasto dos treinos manuais para não
  duplicar). Salvaguarda: se o gasto manual do dia for maior que o do relógio
  (ex.: treino feito sem o relógio), usa-se o maior dos dois — nunca a soma.
- Sem dado do relógio no dia, o gasto efetivo continua sendo o dos treinos
  manuais (comportamento atual).
- Exibir um card de saúde no painel (para o dia selecionado) com os dados acima,
  horário da última sincronização e botão de sincronizar.
- Sincronizar automaticamente ao abrir/retomar o app (se ativado e com
  permissão), e manualmente pelo card e pelas configurações.
- Tela de configurações para conectar/desativar o Health Connect, ver status,
  sincronizar e abrir o Health Connect.

## Não-objetivos (v1)

- iOS / Apple Health.
- Sincronização em segundo plano (WorkManager/periodic) — sincroniza ao abrir,
  ao retomar e manualmente.
- APIs em nuvem do Zepp ou Samsung Health.
- Escrever dados no Health Connect (somente leitura).
- Importar treinos individuais do relógio (só agregados diários).
- Importar peso (evita conflito com o peso do perfil).
- Detalhar estágios do sono (só total dormido).
- Salvar os dias de saúde no backup do Google Drive (fica local, como os
  treinos).
- Registrar os dados do relógio como entradas no diário.

## Restrições e fatos do projeto

- App Flutter Android (`sk.popelis.nutrinutri`), Flutter 3.50 / Dart 3.14,
  AGP 9.3.1, compileSdk 37. O pacote `health` exige compileSdk 37 e AGP 9.1+.
- Health Connect: nativo no Android 14+; app Health Connect na Play Store no
  Android 9–13. Em aparelho sem suporte, o recurso fica indisponível com aviso.
- Banco local Drift hoje em schema v8; `AppSettings` tem configurações globais;
  há padrão de serviço injetável via Riverpod (`RestNotifier`, `SettingsService`)
  e relógio injetável (`Clock`) para testes.
- O resumo diário hoje calcula `caloriesBurned` apenas a partir de entradas de
  diário `EntryType.exercise` (`DiaryService.getSummary`/`getDailyTotals`).
- O painel já faz `metaEfetiva = meta + caloriesBurned` e exibe "queimadas".
- Health Connect deduplica dados de Atividade e Sono pela prioridade de apps
  definida pelo usuário; para outros tipos, agrega tudo. O usuário deve manter
  o Zepp como fonte/prioridade no Health Connect (documentar na tela de ajuda).
- O pacote `health` (carp-dk) oferece `getHealthIntervalDataFromTypes` que
  agrega por intervalo (média de FC, minutos de sono deduplicados) e
  `requestAuthorization` com permissões de leitura; tipos disponíveis incluem
  `ACTIVE_ENERGY_BURNED`, `BASAL_ENERGY_BURNED`, `TOTAL_CALORIES_BURNED`,
  `STEPS`, `HEART_RATE`, `RESTING_HEART_RATE`, tipos de `SLEEP_*`.

## Abordagens consideradas

1. **Health Connect via pacote `health` + tabela local diária (escolhida)**
   - Prós: cobre Zepp e Samsung Health, somente leitura, sem nuvem, sem chaves;
     o pacote já trata permissões, agregação e deduplicação; compatível com o
     toolchain atual; fácil de esconder atrás de uma interface para testes.
   - Contras: depende de um pacote externo; exige permissões e manifest do
     Health Connect; limite prático de 30 dias de histórico no Health Connect
     sem permissão extra de histórico.
2. **Canal nativo Kotlin com `androidx.health.connect:connect-client`**
   - Prós: controle total de filtro por origem (dataOrigin) e agregação.
   - Contras: mais código nativo para manter e testar; o pacote já entrega o
     necessário; esforço maior sem ganho para o escopo v1.
3. **Importação manual (CSV/exportação do Zepp/Samsung Health)**
   - Prós: nenhuma permissão ou dependência.
   - Contras: atrito alto, dados desatualizados, formatos variam; não atende
     "saber com mais precisão" no dia a dia.
4. **Guardar como entradas de diário** (em vez de tabela própria)
   - Rejeitada: mistura métricas diárias agregadas com refeições/treinos,
     dificulta upsert idempotente e polui a lista do diário.

## Decisões de design

### Modelo de dados (schema v9)

Nova tabela `HealthDays` (Drift), uma linha por dia local:

| Coluna | Tipo | Descrição |
| --- | --- | --- |
| `id` (PK) | text | dia local `yyyy-MM-dd` |
| `activeCalories` | real? | kcal ativas do dia |
| `basalCalories` | real? | kcal basais do dia (TMB) |
| `totalCalories` | real? | kcal totais do dia |
| `steps` | int? | passos do dia |
| `avgHeartRate` | real? | FC média do dia (bpm) |
| `restingHeartRate` | real? | FC de repouso do dia (bpm) |
| `sleepMinutes` | int? | minutos dormidos atribuídos ao dia |
| `updatedAt`/`updatedBy`/`deletedAt` | AuditColumns | padrão do projeto |

`AppSettings` ganha:
- `healthSyncEnabled` (bool, default `false`)
- `healthLastSyncAt` (int nullable, ms)
- `healthLastSyncError` (text nullable)

Migração v8 → v9: cria `HealthDays` e adiciona as três colunas. Quem vem de
versões anteriores continua funcionando (o bloco v7 cria tabelas com o schema
atual e os blocos seguintes só adicionam o que falta). Sem alteração no
snapshot do Drive (campos novos assumem default ao decodificar).

### Camada de domínio e acesso ao Health Connect

- `DailyHealthData` (domínio puro): dia + métricas opcionais + `hasAnyData`;
  `activeCalories` efetivo derivado quando ausente (`max(0, total − basal)`).
- Interface `HealthDataSource` (injetável, como `RestNotifier`):
  - `availability()` → disponível / precisa atualizar / indisponível
  - `grantedTypes()` → subconjunto de tipos de leitura concedidos
  - `requestPermissions()` (somente leitura dos tipos acima)
  - `readDays(start, end, grantedTypes)` → lista de `DailyHealthData` já
    normalizada, com os tipos concedidos
  - `openHealthConnectSettings()`
- **Permissões parciais (decisão do design)**: o Health Connect permite ligar e
  desligar cada tipo individualmente. O app aceita qualquer subconjunto
  concedido: sincroniza os tipos permitidos e trata "sem permissão" apenas
  quando nenhum tipo foi concedido. Configurações mostra "permissões parciais
  (n de 7)" com ação para completar; o card exibe só as métricas disponíveis.
  Na sincronização, colunas de tipos sem permissão mantêm o último valor salvo
  (não são apagadas nem sobrescritas); uma linha só é removida se todas as
  colunas de métricas ficarem vazias.
- Implementação `HealthConnectDataSource` usando o pacote `health`:
  - Agrega por dia local (00:00–24:00) com
    `getHealthIntervalDataFromTypes`/leituras equivalentes; para FC média usa a
    média do intervalo; para passos/calorias, totais do intervalo.
  - Sono: minutos dormidos das sessões atribuídos ao dia em que a pessoa
    acordou (sessão termina naquele dia), sem contar tempo acordado/na cama.
  - Normalização: se `activeCalories` ausente e houver `total` e `basal`,
    calcula `total − basal`; se `total` ausente e houver `basal` e `active`,
    calcula a soma; descarta dias sem nenhum dado.
  - Falhas viram exceções tratadas pelo serviço de sync; nunca derrubam o app.
- `HealthRepository`: `getDay(DateTime)`, `getRange(start, end)`,
  `replaceRange(start, end, List<DailyHealthData>, {Set<HealthMetric>? written})`
  — upsert por dia atualizando apenas as métricas informadas em `written`
  (as demais colunas mantêm o valor existente); remove do intervalo apenas os
  dias que ficaram sem nenhuma métrica; dias mais antigos que o intervalo são
  preservados.

### Sincronização

- `HealthSyncService` (injetável: `HealthDataSource`, `HealthRepository`,
  `SettingsService`, `Clock`):
  - `syncRecent({bool manual = false})`: se desativado, não faz nada. Se não
    houver permissão: não pede permissão em sync automático; em manual, pede.
    Lê os últimos 30 dias + hoje (31 dias locais) só dos tipos concedidos,
    normaliza, faz `replaceRange` informando quais métricas foram lidas, grava
    `healthLastSyncAt`; em erro grava `healthLastSyncError` e mantém os dados
    antigos.
  - `enableAndSync()`: pede permissão; se concedida, ativa, limpa erro e
    sincroniza. `disable()`: desliga o auto-sync e mantém os dados salvos.
- Disparos: ao abrir o app e ao retomar (se ativado e já com permissão),
  manualmente no card ("Sincronizar") e nas configurações ("Sincronizar agora").
- Sem permissão ou indisponível: card e configurações explicam o estado e
  oferecem a ação adequada (conectar / abrir Health Connect / atualizar app).

### Regra de gasto calórico

- `EnergyBalance` (função pura): dado o gasto manual do dia (soma das entradas
  de exercício, como hoje) e o `DailyHealthData` do dia:
  - sem dado do relógio (`activeCalories == null`) → gasto manual
  - com dado do relógio → `max(calorias ativas do relógio, gasto manual)`
- O resumo diário do painel e os gráficos passam a usar essa regra para
  `caloriesBurned`: fonte única de verdade para "gasto do dia".
- O card de saúde mostra separadamente: calorias ativas, basais, totais,
  passos, FC média, FC de repouso e sono, sem alterar as metas de macros.

### Interface

- **Painel**: novo `HealthSummaryCard` para o dia selecionado, abaixo do
  resumo calórico:
  - desativado: texto curto + botão "Conectar Health Connect"
  - ativado com dados:
    - linha de energia: **ativas** (kcal somadas à meta), **basais** (kcal) e
      **totais do relógio** (kcal) — "gasto total" no card é o
      `totalCalories` do relógio, não o gasto efetivo do orçamento;
    - grade: passos, FC média, FC de repouso e sono (métricas não concedidas
      ficam ocultas);
    - se o gasto manual do dia for maior que as ativas, nota "Gasto no
      orçamento: W kcal (treino manual)";
    - linha "Atualizado às HH:mm" + botão de sincronizar
  - ativado sem dados no dia: "Sem dados do relógio neste dia" + sincronizar
  - erro com dados anteriores salvos: mantém as métricas e mostra um aviso
    inline "Não foi possível sincronizar…" com tentar novamente; o estado
    "somente erro" só aparece quando não há nenhum dado salvo para o dia
  - indisponível: aviso de aparelho sem Health Connect
- **Configurações**: novo tile "Health Connect" (padrão visual do
  `NotificationSettingsTile`): status (desativado/ativado/sem permissão/
  indisponível), ligar/desligar, "Sincronizar agora", "Abrir Health Connect",
  última sincronização e último erro.
- **Strings** em pt-BR e en via ARB; formatação de sono como `7h 32min`.
- O card de resumo calórico já existente continua mostrando "queimadas"
  (agora com o gasto efetivo) e o saldo.

### Android

- `AndroidManifest.xml`:
  - `ACTIVITY_RECOGNITION` (exigido pelo plugin para passos)
  - `android.permission.health.READ_ACTIVE_CALORIES_BURNED`
  - `android.permission.health.READ_TOTAL_CALORIES_BURNED`
  - `android.permission.health.READ_BASAL_METABOLIC_RATE`
  - `android.permission.health.READ_STEPS`
  - `android.permission.health.READ_HEART_RATE`
  - `android.permission.health.READ_RESTING_HEART_RATE`
  - `android.permission.health.READ_SLEEP`
  - intent-filter `androidx.health.ACTION_SHOW_PERMISSIONS_RATIONALE` na
    `MainActivity` e activity-alias de rationale de permissões conforme a doc do
    pacote `health`.
- Dependência `health` no `pubspec.yaml` (versão mais recente compatível).
- Nenhuma permissão de escrita no Health Connect.

### Testes e critérios de aceite

- Migração v8 → v9 (e v5/v6/v7 → v9) cria `HealthDays` e colunas sem perder
  dados.
- `HealthRepository`: upsert por dia, remoção de dias vazios no intervalo,
  preservação de dias antigos.
- Normalização: fallback `total − basal`, `basal + active`, descarte de dia
  vazio, atribuição de sono ao dia de acordar.
- `EnergyBalance`: sem relógio usa manual; com relógio usa ativo; manual maior
  prevalece; nunca soma.
- Permissões parciais: só um tipo concedido sincroniza só aquela métrica e
  preserva as colunas dos tipos negados; nenhum tipo concedido = sem permissão.
- `HealthSyncService` com fake: sync desativado não lê; automático sem permissão
  não pede; manual sem permissão pede; sucesso grava lastSync; erro preserva
  dados e grava erro; janela de 31 dias.
- Widget tests: card no painel (desativado, dados, sem dados, erro) e tile de
  configurações; resumo calórico usando gasto do relógio.
- `flutter analyze` sem novos erros/avisos; suíte completa passando; APK release
  assinado com a mesma keystore.

## O que fica para o builder decidir

- Detalhes finos da API do pacote `health` (nomes exatos de métodos/chaves,
  paginação/rate limits, como obter FC média e sono por dia) — resolver na
  implementação com testes com fake.
- Layout exato do card (grade responsiva) seguindo o tema coral existente.
- Textos de ajuda sobre prioridade de apps no Health Connect.
