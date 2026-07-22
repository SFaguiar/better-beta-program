# 2026-07-17 — Implementação da decisão de produto: LegacyTwentySixNeighborhood como padrão

Status: **implementação de código e governança nesta fase**, tarefa
posterior à refatoração registrada em
`2026-07-17-blocktags-neighborhoodpolicy-refactor.md`. Nenhum commit foi
feito em nenhum dos dois repositórios. Nenhuma quebra automática de bloco
foi implementada. Nenhuma sessão `runClient` foi executada nesta tarefa
(instrução explícita).

## Objetivo

Implementar a decisão de produto confirmada pelo proprietário: a política
de vizinhança padrão do adaptador singleplayer diagnóstico passa de
`OrthogonalSixNeighborhood` para `LegacyTwentySixNeighborhood`.
`OrthogonalSixNeighborhood` permanece implementada, testada, e disponível
— apenas deixa de ser o padrão.

## Mudança de código (`minecraft-b1.7.3-harvester`, ainda não commitada)

Novo arquivo:
- `client/DefaultHarvestNeighborhoodPolicy.java` — classe isolada, sem
  nenhum import de Minecraft ou StationAPI, contendo apenas
  `static final NeighborhoodPolicy INSTANCE = new LegacyTwentySixNeighborhood();`.
  Extraída especificamente porque `SingleplayerHarvestDiscoveryAdapter`
  importa `net.minecraft.world.World` e tipos StationAPI cujos membros
  adicionados por Mixin (ex.: `World.getBlockState`) não existem na JVM
  plana que a task `test` usa (`tasks.test { useJUnitPlatform() }`, sem o
  classloader Knot do Fabric Loader nem qualquer transformação de Mixin) —
  referenciar o adaptador diretamente de um teste de unidade arriscaria
  depender de membros que aquela JVM nunca aplica. Esta classe nova
  elimina esse risco por completo, dependendo apenas de `core`.

Arquivo alterado:
- `client/SingleplayerHarvestDiscoveryAdapter.java` — linha onde a
  política padrão é selecionada:
  `NeighborhoodPolicy neighborhoodPolicy = DefaultHarvestNeighborhoodPolicy.INSTANCE;`
  (antes: `new OrthogonalSixNeighborhood()`). Javadoc da classe atualizado
  para descrever a decisão confirmada, a justificativa, e o trade-off
  aceito, com referência a `OPEN_QUESTIONS.md` Q0011 (`DECIDED`).

Nenhuma mudança em `core/` — `NeighborhoodPolicy`,
`OrthogonalSixNeighborhood`, `LegacyTwentySixNeighborhood`,
`ConnectedBlockFinder`, `HarvestRequest`, `BlockGroupView` permanecem
exatamente como implementados na tarefa anterior. Nenhuma mudança em
`mixin/client/SingleplayerInteractionManagerObserverMixin.java`.

## Confirmação do contrato de `LegacyTwentySixNeighborhood`

A implementação já existente (criada na tarefa anterior) foi revisada, não
reescrita, contra os requisitos desta tarefa:

- laços `dx, dy, dz` de -1 a 1, ignorando apenas `dx=0, dy=0, dz=0` —
  confirmado por leitura direta do código-fonte já implementado.
- exatamente 26 coordenadas produzidas, sem duplicatas, origem nunca
  incluída — confirmado por
  `NeighborhoodPolicyTest.legacyTwentySixNeighborhood_returnsExactly26NeighborsExcludingOrigin`
  (teste pré-existente, preservado sem alteração).
- conexões por face, aresta, e vértice incluídas — confirmado por
  `NeighborhoodPolicyTest.faceConnection_isReachableUnderBothPolicies`,
  `edgeConnection_isReachableOnlyUnderLegacyTwentySixNeighborhood`,
  `vertexConnection_isReachableOnlyUnderLegacyTwentySixNeighborhood`
  (testes pré-existentes, preservados sem alteração).
- ordem estável correspondente aos laços do legado (`dx` externo, `dy`
  meio, `dz` interno) — confirmado por
  `legacyTwentySixNeighborhood_orderIsDeterministicAcrossRepeatedCalls`
  (teste pré-existente, preservado sem alteração).

Nenhuma reescrita foi necessária — a implementação já satisfazia o
contrato exigido.

## Testes

Todos os testes existentes foram preservados sem alteração:
`ConnectedBlockFinderTest` (17), `NeighborhoodPolicyTest` (12),
`BlockCoordinateTest` (2), `FoundationTest` (1).

Novo arquivo de teste:
- `client/DefaultHarvestNeighborhoodPolicyTest.java` (8 testes, pacote
  `client`, sem iniciar Minecraft):
  1. `adapterDefaultPolicy_isLegacyTwentySixNeighborhood` — confirma que
     `DefaultHarvestNeighborhoodPolicy.INSTANCE` é uma instância de
     `LegacyTwentySixNeighborhood`.
  2. `orthogonalSixNeighborhood_remainsAvailableAndFunctional` — confirma
     que a política não-padrão continua utilizável via
     `ConnectedBlockFinder.discover`.
  3. `adapterDefaultPolicy_includesDiagonalOnlyConnection` — conexão só
     por aresta incluída pela política padrão confirmada.
  4. `adapterDefaultPolicy_includesVertexOnlyConnection` — conexão só por
     vértice incluída pela política padrão confirmada.
  5. `adapterDefaultPolicy_discoversTwoByTwoTrunkAsSingleStructure` —
     tronco 2x2 descoberto como uma única estrutura sob a política padrão
     confirmada.
  6. `adapterDefaultPolicy_originNeverDuplicated`.
  7. `adapterDefaultPolicy_limitStillCountsOrigin` — limite continua
     incluindo a origem.
  8. `adapterDefaultPolicy_planOrderIsDeterministicAcrossRepeatedRuns`.

As propriedades restantes exigidas pela tarefa (`limitReached` mantém o
contrato atual; BFS independente da implementação concreta da política)
já eram cobertas genericamente, para ambas as políticas, por
`ConnectedBlockFinderTest.limitSmallerThanStructure_truncatesAndReportsLimitReached`
e
`NeighborhoodPolicyTest.bfsAlgorithm_isIndependentOfPolicy_swappingPolicyIsTheOnlyDifference`
(ambos pré-existentes, preservados sem alteração) — não duplicados aqui.

Total final: 40 testes JUnit 5 (8 novos + 32 pré-existentes), 0 falhas,
0 erros.

## Busca textual de segurança

Busca por `setBlock`, `removeBlock`, `destroyBlock`, `dropItem`,
`spawnEntity`, `damageItem`/`damageTool`, `Keybinding`/`KeyBinding`,
`PacketHelper`/`Packet`, `dedicated`, `GuiScreen`, e recursão em todos os
arquivos alterados desta tarefa (produção e teste): **zero ocorrências**.
A única correspondência foi a própria frase de comentário "never
recursive" em `ConnectedBlockFinder.java` (falso positivo do padrão de
busca, não uma ocorrência real). Confirmado também: nenhuma chamada
`cancel()`/`setReturnValue()` em nenhum arquivo do Harvester.

## Validação

`.\gradlew.bat clean test classes --console=plain` (Java 17
`17.0.19.10-hotspot`, escopo de processo) → `BUILD SUCCESSFUL in 13s`;
reexecução subsequente (`test classes`, incremental) → exit code `0`,
`BUILD SUCCESSFUL in 9s`, todas as tasks `UP-TO-DATE`. 40 testes, 0
falhas, 0 erros, confirmado via `build/test-results/test/TEST-*.xml`.

Nenhum teste manual no jogo foi executado nesta tarefa (instrução
explícita: "não execute `runClient` ainda").

`git diff --check`: limpo. `git status --short`: apenas
`harvester.mixins.json` modificado (inalterado desde a tarefa anterior,
3 linhas já conhecidas); todos os demais arquivos novos permanecem
untracked. `git diff --stat`/`--name-status`: idênticos aos da tarefa
anterior.

Auditor do knowledge ledger (`better-beta-program`):
19 claims, 4 registros empíricos, 2 discrepâncias, 0 erros, 0 avisos
(nenhuma claim nova foi criada nesta tarefa — nenhuma evidência de
runtime nova foi produzida).

## Documentos de governança atualizados

- `docs/operations/OPEN_QUESTIONS.md` — `Q0011` alterado de `OPEN` para
  `DECIDED`, com decisão, justificativa, trade-off aceito, e detalhes de
  implementação registrados, exatamente conforme instruído.
- `docs/operations/CURRENT_STATE.md` — nota adicionada sobre a troca de
  padrão, explicitando que a evidência de runtime já registrada
  (`CLM-0018`/`CLM-0019`) cobre apenas sessões anteriores a esta troca,
  sob `OrthogonalSixNeighborhood` — o novo padrão ainda não tem cobertura
  de runtime real.
- `docs/knowledge/CLAIM_INDEX.md` — **não alterado**: nenhuma claim nova
  foi necessária, já que nenhuma evidência de runtime nova foi produzida
  nesta tarefa (nenhum `runClient` executado).
- Worklogs históricos (`2026-07-17-bfs-runtime-integration-test.md`,
  `2026-07-17-blocktags-consolidation.md`,
  `2026-07-17-blocktags-neighborhoodpolicy-refactor.md`) — **não
  alterados**.

## O que não foi implementado (por instrução explícita)

Nenhuma configuração ou GUI para alternar entre as duas políticas em
runtime. Nenhuma quebra automática de blocos adicionais. Nenhum teste
manual no jogo (`runClient` não executado). Nenhuma alteração ao
algoritmo BFS além da seleção de política padrão. Nenhuma heurística de
detecção de árvore.

## Próxima ação exata

Nenhuma fase destrutiva (quebra automática) deve começar sem autorização
explícita separada. Se autorizado no futuro: uma sessão de teste manual
sob o novo padrão (`LegacyTwentySixNeighborhood`) elevaria seu
comportamento de runtime real a `PROVEN_WITHIN_SCOPE`, hoje coberto apenas
por teste de unidade.
