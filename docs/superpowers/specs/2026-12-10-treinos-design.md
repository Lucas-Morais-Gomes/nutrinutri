# Treinos — desenho

Data: 2026-12-10
Status: proposto (aguardando aprovação)

## Intenção

Adicionar ao NutriNutri uma área de treinos de academia, com a mesma linguagem
visual do app (tema escuro, destaque coral), para o usuário seguir a ficha do
dia, marcar séries concluídas, controlar o descanso e registrar o treino no
diário.

A referência visual são fichas escuras com título grande, dias da semana,
lista de exercícios, cronômetro total e anel de descanso. O conteúdo real das
fichas (exercícios separados por dia) será fornecido pelo usuário depois; o
desenho precisa suportar essa entrada sem retrabalho.

## Objetivos

- Nova aba **Treinos** na navegação (barra inferior no celular, trilho no
  desktop).
- Lista de fichas com capa, professor, dias da semana, última execução e
  contagem de exercícios.
- Iniciar treino: cronômetro total que corre até o usuário finalizar o treino
  inteiro, mesmo com o app em segundo plano ou fechado.
- Tela do treino ativo com cards por exercício, progresso, séries (repetições,
  carga, descanso) e check por série.
- Check na série inicia o descanso; anel com contagem regressiva e botão
  Pular.
- Descanso continua com o app minimizado/fechado; ao terminar, vibra e toca o
  som configurado.
- Editar série (peso, repetições, aplicar a todas, desfazer, salvar) e guardar
  os valores para as próximas execuções.
- Ao finalizar, registrar o treino no diário como exercício, com duração e
  calorias estimadas.
- Configurações ganham uma seção Treinos: tempo padrão de descanso, vibração
  liga/desliga e som.

## Não-objetivos (v1)

- Editar a ficha dentro do app; as fichas vêm de um seed que o mantenedor
  atualiza.
- Sincronizar histórico de treinos no Google Drive (o diário continua
  sincronizando normalmente).
- Vídeos, execução guiada, contagem automática de repetições, wearables.
- Perfis múltiplos ou compartilhamento de ficha.

## Anti-objetivos

- Cronômetro que pausa quando o app vai para segundo plano.
- Perder a sessão ativa ao fechar o app.
- Bloquear a interface enquanto o descanso corre.
- Depender de internet para consultar a ficha ou marcar séries.

## Restrições

- Flutter 3.50 / Android mínimo 21 (APK atual). Alvo real: celular Android
  físico via APK assinado.
- Banco Drift com migração versionada; snapshot do Drive precisa continuar
  compatível.
- Sem backend próprio; dados locais e sync existente do diário.
- Permissões novas no Android: notificações (13+), alarme exato (12+),
  vibração.

## Abordagens consideradas

### 1. Cronômetro de descanso

- **A — Notificação local agendada (escolhida).** Guardar o instante final do
  descanso e agendar uma notificação exata via `flutter_local_notifications` +
  `timezone`. Som e vibração vêm do canal da notificação; funcionam com o app
  minimizado ou fechado. Ao reabrir, a UI recalcula o restante pelo timestamp.
  Custo: pedir permissão de notificação e de alarme exato; canal precisa ser
  versionado quando o som/vibração muda (configuração de canal é imutável no
  Android).
- **B — Serviço em primeiro plano.** `flutter_foreground_task` mantém o isolate
  vivo e toca som/vibração via Dart. Mais preciso e flexível, mas exige
  notificação permanente durante o descanso e consome mais bateria.
- **C — Timer só no app.** Simples, porém não garante som/vibração com o app em
  segundo plano. Rejeitada.

### 2. Origem das fichas

- **A — Seed em asset importado para o banco (escolhida).** Um JSON versionado
  em `assets/workouts/plans.json` é importado de forma idempotente no primeiro
  uso. O banco guarda planos, exercícios, prescrições de séries, sessões e
  registros; o seed pode ser reimportado quando a lista do usuário chegar.
- **B — Planos só em memória.** Menos código, mas não guarda última execução,
  valores usados nem sessão ativa.
- **C — Planos remotos (planilha/API).** Dependência de rede e de um serviço
  externo; desnecessário para uma lista pessoal.

### 3. Registro no diário

- **A — Uma entrada por treino concluído (escolhida).** Ao finalizar, cria uma
  `DiaryEntry` de exercício com duração e calorias estimadas por MET (peso do
  perfil, MET de musculação). Simples e compatível com painel/gráficos.
- **B — Uma entrada por exercício.** Mais granular, porém polui o diário e o
  resumo diário.

### 4. Mídia dos exercícios

O usuário pediu que, para cada exercício enviado, eu procure uma foto e um GIF
na internet e embuta no app.

- Foto: uma imagem por exercício, convertida para WebP e reduzida (alvo
  ≤ 150 KB), exibida como miniatura e no cabeçalho do card.
- GIF: prévia animada curta (alvo ≤ 2 MB), quando existir fonte com licença
  adequada; sem GIF, usa a foto.
- Fallback: ícone genérico por grupo muscular quando não houver mídia.
- Créditos/licenças registrados em `assets/workouts/CREDITS.md`; assets
  embutidos, sem carregamento de rede em tempo de execução.

## Decisões

- Aba Treinos com destaque **coral** do app, não amarelo da referência.
- Aba nova na navegação existente; ordem: Painel, Treinos, Gráficos,
  Configurações.
- Tela do treino ativo é uma rota de tela cheia, fora do shell com barra
  inferior, com botão de fechar que pede confirmação para abandonar.
- O cronômetro total é derivado de `startedAt` (relógio de parede), nunca de
  um contador decrementado. Fechar e reabrir retoma a sessão ativa.
- O descanso também é derivado de `restEndsAt`; a notificação é agendada para
  esse instante e o anel se atualiza quando o app volta ao primeiro plano.
- Uma sessão ativa por vez; iniciar outro treino pede para finalizar ou
  abandonar o atual.
- Cada exercício tem prescrição por série (repetições e carga). Editar e
  salvar atualiza os valores usados nas próximas execuções **sem sobrescrever
  a prescrição original do seed**.
- Reimportação do seed: as colunas de prescrição (`seedReps`, `seedWeightKg`)
  são substituídas quando `version` do `plans.json` aumenta; as colunas de
  últimos valores do usuário (`lastReps`, `lastWeightKg`) são preservadas.
  Séries que deixarem de existir no seed têm os últimos valores descartados.
- Sessão ativa esquecida: ao abrir o app, uma sessão com mais de 12 h é
  marcada como abandonada (sem entrada no diário) e um novo treino é liberado;
  abaixo de 12 h o app oferece retomar ou descartar. Sempre existe a opção
  explícita de descartar.
- Série concluída pode ser desmarcada: remove o registro da sessão e, se ela
  era a série que disparou o descanso atual, cancela o descanso. Editar uma
  série já concluída altera o registro daquela sessão e pode atualizar os
  últimos valores para as próximas execuções.
- “Concluir todos” marca as séries restantes com os valores prescritos,
  registra os horários e não inicia descanso.
- Mídia: todo exercício recebe uma foto (WebP, alvo ≤ 120 KB) e uma prévia
  animada (WebP animado ou GIF, alvo ≤ 1,5 MB) quando houver fonte com licença
  adequada. Orçamento total de mídia: ≤ 60 MB; sem fonte, usa a foto; sem
  foto, ícone por grupo muscular.
- Configuração de descanso: valor padrão global em Configurações; exercício
  pode sobrescrever com seu próprio tempo. O snapshot do descanso mostra o
  tempo efetivo.
- Som/vibração: canais de notificação versionados por combinação
  (som × vibração), recriados quando a configuração muda; fallback em app
  (haptic + som via asset) quando a permissão de notificação for negada e o
  app estiver em primeiro plano.
- Treino concluído gera entrada de exercício no diário com
  `MET(musculação) × peso(kg) × duração(h)`, usando o peso do perfil; sem
  perfil, 70 kg. A entrada guarda o id da sessão para evitar duplicidade.

## Modelo de dados (Drift, schema v7)

- `WorkoutPlans`: id, título, professor, máscara de dias da semana, asset de
  capa, versão do seed, timestamps de auditoria.
- `WorkoutExercises`: id, planId, ordem, nome, grupo muscular, asset de foto,
  asset de GIF, segundos de descanso (nulo = usar padrão), MET opcional.
- `WorkoutExerciseSets`: id, exerciseId, índice, `seedReps`,
  `seedWeightKg` (prescrição do mantenedor), `lastReps`, `lastWeightKg`
  (últimos valores salvos pelo usuário).
- `WorkoutSessions`: id, planId, startedAt, finishedAt nulo enquanto ativa,
  status (ativa/concluída/abandonada), diaryEntryId nulo.
- `WorkoutSetRecords`: id, sessionId, exerciseId, índice da série,
  repetições feitas, carga usada, completedAt.
- `WorkoutRestState`: por sessão, restEndsAt, série que disparou, canal de
  notificação usado (para cancelar/reagendar).

Seed JSON em `assets/workouts/plans.json`, no formato:

```json
{
  "version": 1,
  "plans": [
    {
      "id": "ficha-b",
      "title": "Ficha B",
      "instructor": "Prof. Carolina Barbieri",
      "weekdays": [1, 2, 3, 4, 5, 6],
      "exercises": [
        {
          "id": "remada-alta-polia",
          "name": "01 - Remada Alta (polia)",
          "muscleGroup": "costas",
          "restSeconds": 60,
          "sets": [
            { "reps": 12, "weightKg": 12.5 },
            { "reps": 12, "weightKg": 12.5 },
            { "reps": 12, "weightKg": 12.5 }
          ]
        }
      ]
    }
  ]
}
```

`weekdays` usa 1 = segunda ... 7 = domingo; a UI mostra S T Q Q S S D.

## Telas e fluxo

1. **Treinos** (`/workouts`): cabeçalho, ficha de hoje em destaque, demais
   fichas em lista. Card com capa, título, professor, dias, última execução,
   “N exercícios” e botão Iniciar treino.
2. **Treino ativo** (rota de tela cheia): barra superior com cronômetro total,
   botão fechar (confirma abandono) e, quando houver descanso, faixa fixa com
   anel, segundos e Pular. Abaixo, cards de exercício com progresso e séries.
3. **Editar série** (bottom sheet): carga com teclado numérico, repetições,
   aplicar a todas, desfazer edição atual, salvar.
4. **Finalizar treino**: resumo (tempo total, séries concluídas, calorias
   estimadas) e confirmação. Ao confirmar, grava sessão, registra no diário e
   volta para a lista com a última execução atualizada.

## Configurações

Nova seção “Treinos” em `settings_page.dart`, antes de Sobre:

- Tempo padrão de descanso: opções 30/45/60/90/120 s e campo customizado.
- Vibração ao fim do descanso: liga/desliga.
- Som ao fim do descanso: Nenhum / Beep / Sino / Som do sistema.
- Explicação curta de que o descanso avisa mesmo com o app fechado, sujeito à
  permissão de notificações.

Persistência em `AppSettings` (colunas novas: `restSeconds`,
`restVibration`, `restSound`) e snapshot do Drive atualizado.

## Treinos e descanso em segundo plano

- `flutter_local_notifications` + `timezone` + fuso local do aparelho.
- Permissões: `POST_NOTIFICATIONS`, `SCHEDULE_EXACT_ALARM`, `VIBRATE`;
  pedido no primeiro descanso e atalho na seção de configurações.
- Se o alarme exato for negado, usar agendamento inexato como fallback e
  mostrar aviso de que o aviso pode atrasar.
- Canal por combinação de som/vibração (`rest_timer_<som>_<vib>`), importância
  alta, som do raw asset e padrão de vibração.
- Ao pular ou concluir o descanso, cancelar a notificação agendada.
- Ao reabrir o app, recalcular o descanso pelo timestamp; se já passou,
  mostrar “Descanso concluído” e limpar o estado.

## Integração com o diário

- Finalizar o treino cria uma entrada `EntryType.exercise` com nome
  “Treino: <título>”, duração em minutos e calorias estimadas.
- O id da entrada fica em `WorkoutSessions.diaryEntryId`; finalizar duas vezes
  não duplica.
- Painel, resumo diário e gráficos existentes passam a refletir o treino sem
  alterações.

## Abstrações para teste

- `Clock` injetável para cronômetro total e descanso.
- `RestNotifier` (interface) para agendar/cancelar notificações; implementação
  real usa o plugin, testes usam fake. Isso evita tocar em plataforma nos
  testes.
- Controladores Riverpod para lista, sessão ativa, descanso e editor de série.

## Testes

- Unitários: duração total, restante do descanso a partir de timestamps,
  progresso do exercício, conclusão de série, cálculo de calorias, edição e
  aplicação de valores a todas as séries.
- Banco: migração v6→v7; importação idempotente do seed; reimportação
  preserva `lastReps`/`lastWeightKg`; retomada de sessão ativa; sessão com mais
  de 12 h vira abandonada; gravação de séries; desmarcar série cancela o
  descanso; vínculo com o diário.
- Widgets: lista de fichas, check de série inicia descanso, anel mostra o
  tempo, editor de série salva, treino finalizado mostra resumo, settings
  persistem.
- Notificação: fake verifica agendamento no instante certo, cancelamento ao
  pular e reagendamento quando a configuração muda.

## Pendências do usuário

- Lista de exercícios separada por dia (fichas, séries, repetições, cargas e
  descanso), para montar o seed.
- Confirmar se a ficha tem dias fixos da semana ou se qualquer ficha pode ser
  iniciada em qualquer dia (o desenho suporta os dois; dias são informativos).
- Revisar e aprovar as fotos/GIFs que eu buscar para cada exercício.

## Riscos

- Fabricantes agressivos podem atrasar notificações mesmo com alarme exato;
  mitigação é o timestamp + aviso ao reabrir.
- GIFs podem inflar o APK; limite de tamanho e conversão para formatos leves.
- A configuração de canal é imutável no Android; por isso o versionamento do
  canal por combinação.
