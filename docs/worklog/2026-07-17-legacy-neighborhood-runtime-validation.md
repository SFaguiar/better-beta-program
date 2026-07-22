# 2026-07-17 — Validação de runtime: LegacyTwentySixNeighborhood (EXP-0005/CLM-0020)

Status: **experimento diagnóstico apenas nesta fase**. Nenhuma edição de
código foi feita antes ou durante este teste (instrução explícita: "Não
edite código antes do teste"). Nenhum commit foi feito em nenhum dos dois
repositórios. Nenhuma quebra automática de bloco foi implementada ou
observada.

## Objetivo

Validar em runtime real, pela primeira vez, que a política padrão de
produção `LegacyTwentySixNeighborhood` (confirmada em
`2026-07-17-legacy-neighborhood-default-decision.md`) inclui corretamente
candidatos conectados somente por aresta e somente por vértice — a lacuna
de cobertura explicitamente registrada ao final daquela tarefa.

## Estado inicial verificado

- `minecraft-b1.7.3-harvester`: branch `port/stationapi-v2`, HEAD
  `ee127c06c4377114dad54fcb9431a80fb6bf04a1`, working tree idêntica ao
  final da tarefa anterior (nenhuma edição de código nesta tarefa).
  `git diff --check` limpo.
- `better-beta-program`: branch `main`, HEAD
  `0731d0dba912bc74efc66f824bc8b2763752fe71`, com as alterações pendentes
  já conhecidas das tarefas anteriores. `git diff --check` limpo (apenas
  avisos de conversão LF/CRLF, sem erro real).

## Procedimento executado

1. Agente lançou `.\gradlew.bat runClient --console=plain` em segundo
   plano, sem timeout, sem sinal de encerramento programado.
2. Operador construiu e quebrou cinco cenários em um mundo descartável
   (ver `EXP-0005` para o registro completo linha a linha).
3. Operador fechou o cliente pela interface normal do jogo.
4. Agente recebeu notificação de conclusão de tarefa em segundo plano
   reportando `exit code 0` — nenhum sinal de encerramento foi enviado
   pela agente em nenhum momento.
5. Agente localizou, leu, e hasheou os logs brutos resultantes.

## Resultados por teste

- **Teste A** (controle, não-tronco): confirmado duas vezes — apenas
  `[EXP-0002]`, nenhum `[HARVEST-PLAN]`.
- **Teste B** (tronco isolado): confirmado duas vezes —
  `totalIncluded=1, additionalCandidates=0`.
- **Teste C** (conexão somente por aresta): confirmado —
  `origin=(-53,70,-39)`, candidato `(-54,71,-39)`, offset relativo
  `(-1,+1,0)` (dois eixos), `totalIncluded=2, additionalCandidates=1`.
- **Teste D** (conexão somente por vértice): confirmado —
  `origin=(-53,70,-40)`, mesmo candidato `(-54,71,-39)`, offset relativo
  `(-1,+1,+1)` (três eixos), `totalIncluded=2, additionalCandidates=1`.
- **Teste E** (estrutura 2x2): confirmado —
  `origin=(-48,71,-30)`, três cantos adicionais formando um quadrado 2x2
  no plano x/z, `totalIncluded=4, additionalCandidates=3`; nenhum dos três
  cantos restantes foi removido em nenhum momento posterior do log.
- **Persistência física**: o candidato de aresta/vértice
  `(-54,71,-39)` só foi removido por uma ação manual e independente,
  posterior a ambas as descobertas C e D — confirmando ausência de
  quebra automática.
- **Achado adicional** (fora do escopo dos 5 testes nomeados): uma árvore
  vanilla natural de 6 blocos (coluna vertical) foi encontrada e quebrada
  incidentalmente, sem contradição com o comportamento esperado.

## Validação de logs

- Exit code: `0` (reportado diretamente pela notificação de conclusão da
  tarefa em segundo plano, não apenas inferido de `BUILD SUCCESSFUL`).
- `BUILD SUCCESSFUL in 5m 9s`.
- Zero ocorrências de `MixinApplyError`, `InvalidMixinException`,
  `InjectionError`, ou "Critical injection failure".
- `run/logs/latest.log` (148 linhas), SHA-256
  `52c021c4a077773292fe0148f85186e5efd8a97143d17fe75184ecb78490cf8f`.
- `run/logs/debug.log` (1322 linhas), SHA-256
  `93f2da7d303593dac46ecac2dcb11880dfd1b1eae0c749d1a1ac9ddd08d3de1c`.
- Ambos confirmados gitignored (`git check-ignore -v` →
  `.gitignore:5:run/`).
- Nenhum arquivo `.gz` compactado correspondente a esta sessão foi
  encontrado (sessão ainda ativa, não rotacionada).

## Status epistemológico

`PROVEN_WITHIN_SCOPE` — os testes C e D produziram `totalIncluded=2`
conforme o critério de sucesso definido antes do teste. Texto da
afirmação, conforme especificado:

> No ambiente singleplayer testado, a política padrão
> `LegacyTwentySixNeighborhood` inclui candidatos conectados somente por
> aresta e somente por vértice.

Limitações registradas (idênticas às especificadas antes do teste):
apenas singleplayer; apenas StationAPI `2.0.0-alpha.6.2`; apenas geração
diagnóstica de `HarvestPlan`; nenhuma quebra automática; nenhuma
validação de drops; nenhuma validação de durabilidade; nenhum
multiplayer; nenhum servidor dedicado; limite 64 não atingido nesta
sessão.

## Documentos criados/alterados

- `docs/knowledge/experiments/EXP-0005.md` (novo).
- `docs/knowledge/claims/CLM-0020.md` (novo).
- `docs/knowledge/CLAIM_INDEX.md` (sincronizado — 20 claims, 5 registros
  empíricos).
- `docs/operations/CURRENT_STATE.md` (bullet `CLM-0020` adicionado;
  nota de escopo desatualizada removida, já que a lacuna que ela
  descrevia foi fechada por este experimento).
- `docs/operations/OPEN_QUESTIONS.md`: `Q0011` **permanece `DECIDED`**,
  não reaberta — apenas uma nota de atualização foi acrescentada
  registrando que a cobertura de runtime antes ausente agora existe para
  os cenários testados.
- Worklogs históricos (`2026-07-17-bfs-runtime-integration-test.md`,
  `2026-07-17-blocktags-consolidation.md`,
  `2026-07-17-blocktags-neighborhoodpolicy-refactor.md`,
  `2026-07-17-legacy-neighborhood-default-decision.md`) — **não
  alterados**.

## Validação final

`git diff --check`: limpo em ambos os repositórios (apenas avisos de
conversão de linha em `better-beta-program`, sem erro real).
`git status --short`: nenhum arquivo Java alterado (nenhuma edição de
código nesta tarefa, confirmado); apenas os arquivos de governança acima,
mais os já conhecidos das tarefas anteriores.
`git diff --stat`/`--name-status`: idênticos aos das tarefas anteriores no
Harvester (`harvester.mixins.json`, 3 linhas, inalterado).

Auditor do knowledge ledger (`better-beta-program`): ver seção seguinte
do relatório desta tarefa para o resultado exato.

## O que não foi feito nesta tarefa (por instrução explícita)

Nenhuma edição de código Java. Nenhuma quebra automática de blocos
adicionais. Nenhuma validação de drops ou durabilidade. Nenhum commit ou
push.

## Próxima ação exata

Nenhuma fase destrutiva deve começar sem autorização explícita separada.
Conforme indicado pelo proprietário: a próxima etapa poderá ser desenhada
para quebrar um único candidato adicional, com proteção contra reentrada
e validação de drops e durabilidade — não implementada nesta tarefa.
