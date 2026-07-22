# 2026-07-17 — Consolidação: teste manual de runtime da integração BFS (EXP-0003/CLM-0018)

Status: **pesquisa, preservação de evidência, e documentação apenas nesta
fase.** Nenhum código foi alterado nesta fase (a refatoração não
destrutiva pedida na mesma tarefa é registrada em um worklog/seção
separada, após esta consolidação). Nenhum commit foi feito.

## Objetivo

Registrar formalmente, com evidência bruta preservada e hasheada, uma
sessão de teste manual que exercitou pela primeira vez a cadeia completa
Mixin observador → `SingleplayerHarvestDiscoveryAdapter` →
`ConnectedBlockFinder` → `HarvestPlan` em runtime singleplayer real —
distinto de `EXP-0002`, cujo log não continha nenhuma linha
`[HARVEST-PLAN]`.

## Estado inicial verificado

- `minecraft-b1.7.3-harvester`: branch `port/stationapi-v2`, HEAD
  `ee127c06c4377114dad54fcb9431a80fb6bf04a1`, working tree com as
  alterações preexistentes já conhecidas (Mixin observador,
  `harvester.mixins.json`, núcleo `core/`, adaptador) — todas preservadas
  sem modificação nesta fase.
- `better-beta-program`: branch `main`, HEAD
  `0731d0dba912bc74efc66f824bc8b2763752fe71`, com as alterações
  pendentes da consolidação anterior (`CLM-0011`–`0017`, `EXP-0002`,
  `Q0010`/`Q0011`) ainda não commitadas.

## Localização e preservação da evidência bruta

Busca read-only em `minecraft-b1.7.3-harvester/run/logs/` (diretório
gitignored — confirmado via `git check-ignore -v`) por `[HARVEST-PLAN]`
em todos os arquivos `.log`/`.log.gz` encontrou o achado em dois arquivos
**ativos, ainda não rotacionados para `.gz`**:

- `run/logs/latest.log` (138 linhas), SHA-256
  `3c61996ad4ba66c53dc00f1d853385019150dd240e7b1d61e7a715b841d68927`.
- `run/logs/debug.log` (1308 linhas, inclui linhas `DEBUG` com
  `includedBlocks` completas, ausentes do `latest.log` de nível `INFO`),
  SHA-256 `ec1fe7097a3e49befbe4427f6188838976d75c35445ceb8c65ef460b8f592a9a`.

Nenhum arquivo `.gz` compactado contém esta evidência — os arquivos
compactados mais recentes (`2026-07-17-4.log.gz`, `debug-1.log.gz`,
ambos de 19:02) são de uma sessão anterior a esta (confirmado por
`zgrep -l HARVEST-PLAN *.gz`, sem resultado). Nenhum processo
Java/Minecraft estava em execução no momento desta verificação.

## Achado principal

O log confirma, byte-a-byte, os três cenários especificados pela tarefa
que motivou este registro:

1. Dois blocos não-tronco (`preBlockId=2`, `preBlockId=3`, dois cada)
   produziram `[EXP-0002]` sem nenhum `[HARVEST-PLAN]` correspondente.
2. Um tronco isolado em `(-21, 71, -28)` produziu um plano com
   `totalIncluded=1`, `additionalCandidates=0`, `limitReached=false`.
3. Um tronco em `(-58, 69, -46)` produziu um plano com `totalIncluded=6`,
   `additionalCandidates=5`, `limitReached=false` — a listagem `DEBUG`
   revela que a estrutura é uma **coluna vertical** de 6 blocos (mesmo
   `x`/`z`, `y` de 69 a 74), não múltiplos troncos lado a lado como a
   descrição "árvore com múltiplos troncos" poderia sugerir. Registrado
   como achado, não como contradição da tarefa de origem — apenas uma
   precisão sobre a topologia real observada.

Nenhum erro de Mixin (`MixinApplyError`/`InvalidMixinException`/
`InjectionError`/"Critical injection failure") em nenhum dos dois
arquivos. Apenas o entrypoint client carregou. Nenhuma quebra de bloco
além das quatro relatadas aparece no log — nenhum dos 5
"additionalCandidates" da segunda estrutura foi de fato removido.

## Limitação epistemológica importante

O log de jogo **não registra** o código de saída do processo nem a saída
do passo de build (`BUILD SUCCESSFUL`) que precedeu a sessão — ambos são
reportados pelo operador, não verificados independentemente a partir do
conteúdo do log por esta agente. Isso é registrado explicitamente em
`EXP-0003`/`CLM-0018`, não omitido.

## Documentos criados/alterados

- `docs/knowledge/experiments/EXP-0003.md` (novo).
- `docs/knowledge/claims/CLM-0018.md` (novo).
- `docs/knowledge/CLAIM_INDEX.md` (sincronizado).
- `docs/operations/CURRENT_STATE.md` (bullet de `CLM-0011` corrigido —
  não dizer mais que a integração é `NOT_EXECUTED`, já que agora há
  evidência de runtime; novo bullet para `CLM-0018`).
- `docs/operations/OPEN_QUESTIONS.md`: **não alterado** — nenhuma questão
  existente muda de estado por esta evidência; `Q0010`/`Q0011`
  permanecem `OPEN`, pendentes do proprietário, e esta nova evidência não
  decide nenhuma delas por si só.

## Próxima ação exata

Após esta consolidação: refatoração não destrutiva planejada na mesma
tarefa (captura de `BlockState` próprio, classificação por
`BlockTags.LOGS`, abstração `NeighborhoodPolicy`) — registrada
separadamente, com seu próprio worklog/atualização de claims após a
validação de testes. Nenhuma quebra automática de blocos adicionais deve
ser implementada antes de `Q0010`/`Q0011` serem decididas pelo
proprietário.
