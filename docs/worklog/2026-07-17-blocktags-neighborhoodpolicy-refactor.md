# 2026-07-17 — Refatoração não destrutiva: BlockTags.LOGS + NeighborhoodPolicy

Status: **implementação de código nesta fase**, na mesma tarefa cuja Fase A
(documentação/consolidação) está registrada em
`2026-07-17-bfs-runtime-integration-test.md`. Nenhum commit foi feito em
nenhum dos dois repositórios. Nenhuma quebra automática de bloco foi
implementada.

## Objetivo

Executar a refatoração não destrutiva explicitamente pedida na mesma
tarefa que motivou `EXP-0003`/`CLM-0018`: (A) capturar o `BlockState`
pré-quebra em armazenamento próprio do Harvester; (B) classificar a origem
via `BlockTags.LOGS`; (C) classificar os vizinhos da mesma forma; (D)
remover o literal semântico `17` do adaptador; e introduzir uma abstração
`NeighborhoodPolicy` (seis vizinhos como padrão transitório, 26 vizinhos
disponível, sem declarar isso decisão final).

## Mudanças de código (`minecraft-b1.7.3-harvester`, ainda não commitadas)

Novos arquivos em `core/`:
- `NeighborhoodPolicy.java` — interface `neighborsOf(BlockCoordinate):
  Iterable<BlockCoordinate>`.
- `OrthogonalSixNeighborhood.java` — delega a
  `BlockCoordinate.orthogonalNeighbors()` (comportamento já testado,
  preservado sem alteração).
- `LegacyTwentySixNeighborhood.java` — 26 vizinhos (`dx,dy,dz` de -1 a 1,
  excluindo a origem), ordem fixa `dx` externo/`dy` meio/`dz` interno.
- `BlockGroupView.java` — interface `isMember(BlockCoordinate): boolean`,
  com fábrica estática `byId(BlockWorldView, BlockMatcher)` para
  composição por ID (usada por todos os testes existentes).

Arquivos alterados em `core/`:
- `ConnectedBlockFinder.java` — `discover` passa a receber
  `(HarvestRequest, BlockGroupView, NeighborhoodPolicy)` em vez de
  `(HarvestRequest, BlockWorldView)`; a lógica de travessia é idêntica,
  apenas delega a busca de vizinhos e o teste de pertencimento aos dois
  novos parâmetros em vez de chamar `current.orthogonalNeighbors()` e
  `matcher.matches(view.getBlockId(...))` diretamente.
- `HarvestRequest.java` — construtor perde o parâmetro `BlockMatcher`
  (4 parâmetros em vez de 5); a regra de pertencimento passou a ser uma
  responsabilidade separada, passada diretamente a `discover`.
- `BlockMatcher.java`, `BlockWorldView.java` — javadoc atualizado para
  referenciar `BlockGroupView` como o ponto de composição atual; nenhuma
  mudança de comportamento.

Arquivo reescrito em `client/`:
- `SingleplayerHarvestDiscoveryAdapter.java` — `DIAGNOSTIC_WOOD_BLOCK_ID =
  17` removido por completo; `discoverForCompletedBreak` agora recebe um
  `BlockState` (capturado pelo chamador) e classifica a origem via
  `preBreakState.isIn(BlockTags.LOGS)`; o `BlockGroupView` para os
  vizinhos usa `world.getBlockState(coordinate...).isIn(BlockTags.LOGS)`;
  `OrthogonalSixNeighborhood` é instanciado como política padrão
  transitória. O `preBreakBlockId` que o método ainda recebe é
  exclusivamente metadado de diagnóstico, carregado para
  `HarvestRequest.originBlockId()`, nunca lido para classificar.

Arquivo alterado em `mixin/client/`:
- `SingleplayerInteractionManagerObserverMixin.java` — novo campo
  `@Unique private BlockState harvester$preBreakBlockState`, capturado em
  `@Inject(@At("HEAD"))` via `minecraft.world.getBlockState(x, y, z)` (o
  mesmo método público que
  `SingleplayerInteractionManagerMixin.stationapi_breakBlock_state` da
  própria StationAPI usa internamente — nunca o campo privado dela). O
  campo é repassado ao adaptador e zerado após uso, no mesmo padrão já
  usado para os campos `int` existentes.

## Testes

- `ConnectedBlockFinderTest.java` — os 17 testes existentes foram
  adaptados às novas assinaturas via um helper privado
  `discoverLogGroup(request, world)` que fixa
  `BlockGroupView.byId(world, BlockMatcher.ofId(LOG))` e
  `OrthogonalSixNeighborhood`; nenhuma asserção ou cenário foi alterado.
- `NeighborhoodPolicyTest.java` (novo, 12 testes): geração de vizinhos para
  as duas políticas (seis exatos / 26 exatos, excluindo a origem), ordem
  determinística para ambas, conexão por face (ambas as políticas),
  conexão por aresta (só 26 vizinhos), conexão por vértice (só 26
  vizinhos), tronco 2x2 completo (conectado por face em ambas as
  políticas — documentado explicitamente por que esse caso não distingue
  as duas), duas estruturas de um bloco unidas apenas por vértice (só
  mescla sob 26 vizinhos — o caso que de fato distingue as políticas),
  independência do BFS em relação à política (mesmo request/mundo, só a
  política muda, resultado muda), e visitação sem duplicatas sob a
  política de 26 vizinhos.
- Classificação por `BlockTags.LOGS` no adaptador: **não testável em
  unidade pura** (exige registro StationAPI inicializado). Documentado no
  próprio javadoc do adaptador, com referência ao procedimento de
  integração manual já registrado em `EXP-0003`/agora `EXP-0004`.

Total: 32 testes JUnit 5 (2 + 17 + 12 + 1 pré-existente), 0 falhas, 0
erros — confirmado via `build/test-results/test/TEST-*.xml`, não apenas
pela saída resumida do Gradle.

## Validação

1. `.\gradlew.bat clean test classes --console=plain` (Java 17 temporário,
   `JAVA_HOME`/`PATH` com escopo de processo apenas) → `BUILD SUCCESSFUL in
   17s`, `compileJava` bem-sucedido (confirma que `BlockState`,
   `BlockTags`, `world.getBlockState(...)` resolvem corretamente contra os
   jars reais da StationAPI, não apenas contra suposições de leitura de
   código-fonte).
2. Teste de fumaça manual: a agente lançou `.\gradlew.bat runClient
   --console=plain` **em segundo plano, sem nenhum timeout**; o operador
   quebrou dois blocos não-tronco, um tronco isolado, e um tronco
   conectado, depois fechou o cliente pela própria interface do jogo. A
   agente verificou diretamente que o processo terminou por conta própria
   (nenhum sinal de encerramento foi enviado por ela) com
   `BUILD SUCCESSFUL in 2m 14s` na saída completa do Gradle — distinção
   registrada com cuidado, já que uma tarefa anterior desta mesma sessão
   havia corrigido uma descrição imprecisa de um encerramento por timeout
   como se fosse "BUILD SUCCESSFUL"/"encerramento limpo". Aqui a
   agente tem evidência direta (a própria saída do processo que ela
   iniciou e nunca interrompeu), não apenas o relato do operador.
3. Resultado registrado formalmente em `EXP-0004`/`CLM-0019` (ver seção
   seguinte).

## Evidência de runtime pós-refatoração

Ver `docs/knowledge/experiments/EXP-0004.md` e
`docs/knowledge/claims/CLM-0019.md` para o registro completo. Resumo:
`run/logs/latest.log` (SHA-256
`c026f27ec26894aba2666a6f10246f1171150925873f01ef1272627f24ba426a`) e
`run/logs/debug.log` (SHA-256
`500141d2795e1213e937c7d9b8625461957d94acfa32fe662d4eaf45b25f83d5`)
confirmam: dois blocos não-tronco sem `[HARVEST-PLAN]`; um tronco isolado
(`totalIncluded=1`); uma cadeia vertical de 5 blocos
(`totalIncluded=5, additionalCandidates=4`); zero erros de Mixin do
Harvester (dois avisos `WARN` presentes pertencem a outros módulos da
StationAPI, não ao Harvester).

## Documentos atualizados

- `docs/knowledge/claims/CLM-0019.md` (novo).
- `docs/knowledge/experiments/EXP-0004.md` (novo).
- `docs/knowledge/CLAIM_INDEX.md` (sincronizado — 19 claims, 4 registros
  empíricos).
- `docs/operations/CURRENT_STATE.md` (`CLM-0012` atualizado para 32
  testes; `CLM-0018`/`CLM-0019` distinguidos explicitamente por código
  antigo vs. refatorado; `Q0010` referenciado como `DECIDED`).
- `docs/operations/OPEN_QUESTIONS.md`:
  - `Q0010` → `DECIDED — Alternativa A adotada e implementada` (instrução
    direta do proprietário nesta sessão).
  - `Q0011` → permanece `OPEN` quanto à decisão final de 6 vs. 26
    vizinhos (conforme instrução explícita de não declarar isso decisão de
    produto), mas passa a registrar que a abstração `NeighborhoodPolicy`
    (Alternativa C) já está implementada e testada.

## O que não foi implementado (por instrução explícita)

`setBlock`, remoção de bloco, drops, durabilidade, keybinding, networking,
multiplayer, servidor, configuração, GUI, e qualquer quebra automática de
candidatos adicionais. `LegacyTwentySixNeighborhood` existe como política
disponível, mas não está integrada ao adaptador (que continua usando
`OrthogonalSixNeighborhood` como padrão transitório).

## Próxima ação exata

Nenhuma quebra automática de blocos adicionais deve ser implementada antes
de `Q0011` ser decidida pelo proprietário. Próximo passo natural, se
autorizado: exercitar `LegacyTwentySixNeighborhood` em runtime real (hoje
coberta apenas por teste de unidade), e/ou decidir Q0011 para então
avaliar se a quebra automática de candidatos adicionais deve começar a ser
projetada.
