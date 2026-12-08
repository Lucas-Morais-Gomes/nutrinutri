# Gramatura por ingrediente nas refeições

Data: 2026-12-07
Tamanho: mudança pequena/média (uma tela, uma coluna nova no banco, prompt da IA e testes).

## Intenção e porquê

Hoje a análise de uma refeição devolve apenas os totais do prato (calorias,
carboidratos, proteína etc.). O usuário quer ver e ajustar a gramatura de cada
ingrediente identificado pela IA (ex.: arroz 120 g, carne moída 100 g, feijão
80 g) no mesmo formulário onde já aparecem os valores nutricionais. Ao corrigir
uma gramatura, os nutrientes totais devem ser recalculados, porque a estimativa
de porção por foto é imprecisa e o ajuste é o que torna o registro útil.

## Objetivos

- A IA devolve uma lista de ingredientes, cada um com nome, gramas e seus
  próprios nutrientes.
- O formulário da refeição mostra um campo numérico de gramas para cada
  ingrediente, no mesmo estilo dos campos de nutrientes atuais.
- Editar a grama de um ingrediente recalcula os campos de nutrientes totais
  (soma dos ingredientes, proporcional à grama informada).
- Ingredientes e gramas são persistidos e reaparecem ao editar o registro.
- Se a IA não devolver ingredientes, o app continua funcionando exatamente como
  hoje.

## Não objetivos

- Não altera o painel/dashboard, gráficos ou resumo diário.
- Não altera o fluxo de exercício.
- Não faz estimativa por foto de ingredientes isolados fora do formulário.
- Não muda o modelo de dados de métricas existente (`entry_metrics`).

## Restrições

- Os modelos gratuitos usados (OpenRouter) nem sempre seguem JSON à risca; o
  contrato precisa ser tolerante e ter fallback para o comportamento atual.
- Banco local e sincronização via Google Drive: a migração não pode quebrar
  snapshots antigos (campo novo precisa ser opcional).
- Textos de interface devem existir em inglês e português (ARB + gen-l10n).

## Abordagens consideradas

A. **Ingredientes com macros individuais + recálculo (escolhida).** A IA devolve
   `ingredients: [{name, grams, metrics}]`; o total é a soma dos ingredientes.
   Editar a grama escala os macros daquele ingrediente e recompõe os totais.
   Custo: prompt maior e mais chance de resposta incompleta nos modelos grátis.
   Ganho: o campo de grama realmente corrige a nutrição do registro.
B. **Ingredientes só com gramas, sem recálculo.** Mais simples e robusto, mas o
   campo não influencia os nutrientes — o ajuste vira decoração.
C. **Apenas exibição das gramas.** Não atende ao pedido de campo editável.

## Decisões de implementação

- **Domínio:** `IngredientEstimate` (nome, gramas, `Map<NutritionMetricType,
  double>`). `DiaryEntry.ingredients` opcional, padrão lista vazia.
- **Persistência:** coluna `ingredientsJson` (texto nullable) em
  `diary_entries`, schema v6. Serialização manual de uma lista de mapas no
  domínio; a sincronização já propaga a coluna via `toJson`/`fromJson` do drift.
- **Prompt de comida:** adicionar `ingredients` com `name`, `grams` e `metrics`
  (mesmas chaves do total), exigindo que o total seja a soma dos ingredientes.
- **Parsing:** se `ingredients` vier válido, os totais persistidos são a soma
  dos ingredientes; caso contrário, usa-se o bloco `metrics` atual.
- **Formulário:** o manager mantém um controller de gramas por ingrediente e
  guarda a grama/nutrientes de referência recebidos da IA. Ao mudar qualquer
  grama, recalcula todos os campos de nutrientes. Ao salvar, grava as gramas
  atuais e os macros correspondentes em cada ingrediente.
- **UI:** seção "Ingredientes" acima ou junto dos nutrientes, com campos
  rotulados `Nome (g)`. Sem ingredientes, a seção não aparece.
- **i18n:** novas chaves `loggingIngredients` (título da seção) e
  `loggingIngredientGrams` (se necessário), em en/pt.

## O que fica a cargo do construtor

- Ordem visual exata da seção dentro do formulário.
- Arredondamento dos valores recalculados (seguir o padrão de 1 casa decimal já
  usado no app).
- Testes adicionais além do parsing/recálculo e do `flutter analyze`/`test`.
