# Current State — Better Beta Program

- Última revisão documental: 2026-07-24 (sessão de release final `1.0.0`)
- Estado observado antes deste checkpoint:
  - `better-beta-program`: `864e96c7549fe773f2fc9242a9c885bb748f2507`
  - `minecraft-b1.7.3-harvester`: `932a6bfb7141a74fe70ad83461285e0310bf2a8c`
    (commit final de `main` após squash merge de `release: Harvester 1.0.0`,
    tag `v1.0.0`)
- Consulte `git rev-parse HEAD` para os HEADs atuais. Este documento não deve
  tentar declarar o commit que o contém.

## Harvester `1.0.0` — release final publicada (2026-07-24)

**Supera a reabertura registrada na seção seguinte** ("Harvester 1.0.0 →
1.0.0-beta.1 — designação de release final `SUPERSEDED`"): o backlog de 8
itens obrigatórios listado naquela reabertura (integração de configuração
gráfica, consolidação de drops, gate de ferramenta para troncos, toggles
por categoria/bloco, terra/cascalho subterrâneos, folhas, plantações
maduras, auditoria de gaps) foi implementado, testado, e publicado nesta
sessão como a versão final `1.0.0` — não mais `1.0.0-beta.1`.

- Commit final de `main`: `932a6bfb7141a74fe70ad83461285e0310bf2a8c`
  (squash merge do PR
  [#3](https://github.com/SFaguiar/minecraft-b1.7.3-harvester/pull/3),
  "release: Harvester 1.0.0").
- Tag anotada: `v1.0.0`, apontando exatamente para esse commit.
- GitHub Release:
  https://github.com/SFaguiar/minecraft-b1.7.3-harvester/releases/tag/v1.0.0
  (não é prerelease, não é draft).
- JAR: `harvester-b1.7.3-1.0.0.jar`, SHA-256
  `15d5de139fa02b8b4a96b7c1716a322ec833e0602014645f3d207cb6bbe686ef`
  (confirmado idêntico entre build local e asset remoto pelo digest
  reportado pela própria API do GitHub).
- 279 testes automatizados, 0 falhas (verificado nesta sessão, tanto no
  commit de release quanto no commit final de `main` após o squash
  merge).
- Gate de runtime manual: 10 testes finais, todos `PASS`, sem ressalvas
  (singleplayer, multiplayer, servidor dedicado) — conforme declarado
  pelo proprietário na autorização desta release; não reexecutado por
  este agente nesta sessão, que verificou apenas build, testes
  automatizados, e conteúdo/hash do artefato.
- Licença: código próprio do Harvester sob `0BSD`
  (`minecraft-b1.7.3-harvester/LICENSE`,
  `docs/decisions/0004-ownership-and-0bsd-authorization.md`); dependências
  preservadas sob suas próprias licenças (`docs/LICENSE_AUDIT.md`). Ver
  `Q0001` em `OPEN_QUESTIONS.md` (encerrada).
- `Q0009` (`OPEN_QUESTIONS.md`): `SUPERSEDED` pela consolidação de drops
  entregue nesta release.
- `v1.0.0-beta.1` (tag e GitHub prerelease) preservada sem alteração —
  não movida, não apagada.
- Nenhum bloqueador conhecido para esta release.

## Harvester 1.0.0 → 1.0.0-beta.1 — designação de release final `SUPERSEDED` (histórico, ver seção acima)

**`SUPERSEDED`.** A seção abaixo ("Harvester 1.0.0 — release") e o worklog
`docs/worklog/2026-07-22-harvester-1.0.0-release.md` registraram, na
sessão anterior, a conclusão do Harvester como versão estável final
`1.0.0`. Essa conclusão específica — a designação de **release final** —
está superada nesta sessão: `v1.0.0` (tag local, nunca publicada
remotamente) foi removida, e o estado atual é republicado como
`1.0.0-beta.1` (tag local e remota `v1.0.0-beta.1`,
`minecraft-b1.7.3-harvester` commit
`e71d9b849ebb279600d81ba596df69d727da6753`; JAR
`harvester-b1.7.3-1.0.0-beta.1.jar`, SHA-256
`7a2dd72e286cd64acc10ef36979015f9e4e35029654e247fa914da80ada78e61`).

O que **não** é superado por esta reabertura:

- os 221 testes automatizados e a evidência técnica registrada em
  `CLM-0030`/`EXP-0012` (tranche 3, execução server-authoritative da
  cadeia de quebra) — comportamento correto, não revisitado;
- a ADR 0002 (`Accepted`, Revision 5) — decisão funcional válida, não
  reaberta;
- a ADR 0004 (`Accepted`) — idem;
- qualquer claim técnica do ledger (`CLM-0001`–`CLM-0030`).

O que **é** reaberto: exclusivamente o marco de **release final/estável**.
Há ajustes funcionais e de UX planejados (consolidação de drops,
gate de ferramenta para troncos, integração com configuração gráfica,
novas categorias de bloco — ver
`minecraft-b1.7.3-harvester/docs/PRE_RELEASE_HANDOFF.md` para a lista
completa) antes de uma versão `1.0.0` final poder ser novamente
declarada. Nenhuma dessas mudanças está arquiteturalmente planejada em
detalhe ainda — cada uma exige sua própria decisão de design antes da
implementação começar. Ver `NEXT_ACTIONS.md` para o backlog reaberto.

## Harvester 1.0.0 — release (histórico, ver nota `SUPERSEDED` acima)

Harvester atingiu sua primeira versão estável, `1.0.0`
(`minecraft-b1.7.3-harvester` tag local `v1.0.0`, commit
`338b36f5ac19678d404117cb4a20f99ad0625d94`; JAR
`harvester-b1.7.3-1.0.0.jar`, SHA-256
`9a6a58825619ca5d2053c121836f27f97a866c65f31274e7535468a2f3c22fb7`). 221
testes automatizados, 0 falhas. Escopo concluído para esta versão inicial:
mineração em veios singleplayer (troncos e minérios), configuração por
arquivo, e multiplayer opcional server-authoritative completo (tranches
1–3: descoberta de suporte, ativação por jogador com rate limit e
lifecycle determinístico, e execução da cadeia de quebra pelo servidor —
ver `CLM-0030`/`EXP-0012`, nova nesta sessão de release). ADR 0002
(mecanismo de hook de quebra) atualizada de `Proposed` para
**`Accepted (Revision 5)`** nesta mesma sessão, com base na evidência de
produção que agora satisfaz sua regra de aceitação. Melhorias não
bloqueadoras (rate limit configurável, GUI, servidor dedicado fora do
Loom, cobertura ampliada de veios de lápis/redstone) permaneciam em
backlog, não bloqueavam aquela release. Nenhum push havia sido realizado
até aquele ponto.

**Nota de reabertura (2026-07-22, sessão seguinte)**: a designação
"release final"/"versão estável" acima está `SUPERSEDED` — ver seção
acima. O JAR `harvester-b1.7.3-1.0.0.jar` e sua tag `v1.0.0` nunca foram
publicados remotamente e não devem ser recriados; a designação pública
correta a partir de agora é `1.0.0-beta.1`. Os fatos técnicos desta seção
(221 testes, hash do JAR `1.0.0`, commits, ADR 0002 `Accepted`)
permanecem corretos como registro histórico do estado naquele momento —
apenas a conclusão de que essa era a versão final está superada.

## Harvester

- Branch: `port/stationapi-v2`
- Fundação de build: qualificada.
- JAR reprodutível conhecido:
  `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`.
- Runtime cliente MultiMC:
  - Babric Clean: qualificado;
  - StationAPI Baseline: qualificado;
  - Harvester Dev Test: qualificado.
- `runServer` de desenvolvimento: qualificado.
- Servidor dedicado em instalação limpa fora do Loom: pendente.
- Gameplay singleplayer: iniciado. Keybinding de ativação, observador de
  quebra, descoberta BFS (`BlockTags.LOGS`, 26 vizinhos), e cadeia
  completa de candidatos implementados e validados por build e 40 testes
  automatizados (`CLM-0012`, `CLM-0019`, `CLM-0020`).
- `harvester.mixins.json`: Mixins do Harvester implementados
  (`SingleplayerInteractionManagerObserverMixin` e o listener de
  keybinding).
- Configuração autônoma (`config/harvester.properties`): implementada e
  validada em runtime real (`CLM-0021`, `EXP-0006`) — ver `## Ledger`
  abaixo. Commitada em `minecraft-b1.7.3-harvester` `8fdcbd5`.
- Mineração em veios singleplayer (troncos generalizados + minérios por
  tag específica/fallback por identidade, gate de ferramenta
  autoritativo, toggles `harvestLogs`/`harvestOres`): implementada e
  validada em runtime real (`CLM-0022`, `EXP-0007`) — ver `## Ledger`
  abaixo. 108 testes, 0 falhas. Commitada em `minecraft-b1.7.3-harvester`
  `7be5980`.
- Pendente de validação manual: drops por log (segue só observação
  visual); cadeia multibloco de lápis; participação independente de
  redstone apagada na mesma cadeia de uma acesa — as três com escopo
  registrado em `CLM-0022`.
- Multiplayer opcional, tranche 1 (descoberta de suporte
  `harvester:support`): implementada e validada em runtime real
  (`CLM-0025`, `EXP-0009`) — ver `## Ledger` abaixo. Mesmo JAR com
  separação client/server; máquina de estados de descoberta com
  timeout de 5s; anúncio server-first, sem C2S;
  `multiplayerAllowed=false` por padrão; sem `harvester:active`, estado
  ativo por jogador, hook de quebra, ou BFS server-side ainda. 133
  testes, 0 falhas. Commitada em `minecraft-b1.7.3-harvester`
  `5011f0c4098ba3ddc4cdc5f23ac1c3ea77088153`.
- Compatibilidade multiplayer com clientes StationAPI sem Harvester:
  validada em runtime real (`CLM-0027`, `EXP-0010`) — ver `## Ledger`
  abaixo. `isModded()` confirmado (disassembly) como sinal de presença
  da StationAPI, não do Harvester; identificador `MessagePacket`
  desconhecido confirmado (disassembly) como no-op estrutural da
  StationAPI, não código defensivo do Harvester; runtime real (cliente
  `b1.7.3 - StationAPI Baseline`, sem Harvester, contra servidor
  `CURRENT`) confirma login, ~93s de sessão normal, sem `Bad packet id`,
  desconexão auto-iniciada. Matriz final de compatibilidade
  (4 pareamentos cliente/servidor) consolidada em
  `minecraft-b1.7.3-harvester/docs/ARCHITECTURE.md`. Nenhuma alteração de
  código foi necessária. Commitada em `minecraft-b1.7.3-harvester`
  `3e45ff3a6f2c7ffb0ec6601b27a014860020b063` (`docs`-only).
- Multiplayer opcional, tranche 2 (`harvester:active` C2S, estado ativo
  por jogador, rate limit, lifecycle determinístico, observador de
  quebra server-side): implementada e validada (`CLM-0028`, `EXP-0011`,
  ADR 0004 `Accepted`) — ver `## Ledger` abaixo. `harvester:active`
  estrito (um booleano, sem campo extra); servidor autoritativo
  (`isModded()` + `supportAnnounced` + `multiplayerAllowed` ao vivo);
  estado por jogador em `HarvesterMultiplayerServerRegistry`
  (`IdentityHashMap`, sem GC); rate limit fixo de 4 transições/s/jogador
  (janela deslizante); quatro hooks de lifecycle determinísticos
  (desconexão comum, kick, respawn, troca de dimensão) mais
  encerramento do servidor; hook observador
  (`ServerPlayerInteractionManagerObserverMixin` em
  `tryBreakBlock(III)Z`) puramente observacional, sem cancelar, alterar
  retorno, executar BFS, ou quebrar bloco adicional. 194 testes, 0
  falhas. Commitada em `minecraft-b1.7.3-harvester`
  `fb26b2b28cf4c15336187f2e51f4aaaef468224b`.
- Multiplayer opcional, tranche 3 (execução server-authoritative da
  cadeia de quebra — BFS/classificação/quebra em cadeia server-side,
  guard de reentrância, pacote `game` compartilhado): implementada e
  validada (`CLM-0030`, `EXP-0012`) — ver `## Ledger` abaixo. 221 testes,
  0 falhas. Commitada em `minecraft-b1.7.3-harvester`
  `3d590bbd5fa6b91beb23ea43c3c078018ab706ad`, registrada nesta governança
  na sessão de release `1.0.0` (2026-07-22). A designação de release final
  daquela sessão está **`SUPERSEDED`** (ver seção "Harvester 1.0.0 →
  1.0.0-beta.1" acima) — a claim técnica em si (`CLM-0030`) permanece
  válida; republicado como `1.0.0-beta.1` na sessão seguinte, mesmo dia,
  com backlog pré-release reaberto (ver `## Próxima ação`).

## Hook de quebra

A ADR 0002 foi atualizada para **`Accepted (Revision 5)`** na sessão de
release `1.0.0` (2026-07-22). Ambos os candidatos fortes identificados
pela fonte pinada —

- singleplayer:
  `SingleplayerInteractionManager.breakBlock(IIII)Z`;
- servidor:
  `ServerPlayerInteractionManager.tryBreakBlock(III)Z` —

foram implementados em produção (três tranches), cobertos por 221 testes
automatizados, e validados em múltiplas sessões de runtime real,
satisfazendo a própria regra de aceitação da ADR ("accept the ADR if both
candidates behave as required") com evidência mais forte do que os
Experimentos A/B minimamente escopados originalmente teriam produzido.
Ver `docs/decisions/0002-block-break-hook-selection.md`, seção
"Acceptance decision (Revision 5)", e `CLM-0030`.

Readiness atual:

- arquitetura candidata: `ACCEPTED`;
- injector, captura e prioridade: `ACCEPTED`;
- ADR aceita: sim (`Accepted`, Revision 5, 2026-07-22).

## Ledger

O ledger permanece em `docs/knowledge/`, com correções epistemológicas:

- `CLM-0001`, `CLM-0002` e `CLM-0003`: `STRONG_INFERENCE`;
- `CLM-0005`: escopo negativo limitado aos módulos pesquisados;
- `CLM-0006`: uma observação cliente, `OBSERVED_ONCE`;
- `CLM-0010`: três logs `runServer`, `REPRODUCED`;
- `EXP-0001`: `RETROSPECTIVE_EVIDENCE_REVIEW`, não experimento novo.
- `CLM-0011`: observador `[EXP-0002]` de quebra singleplayer, elevado a
  `PROVEN_WITHIN_SCOPE` após log bruto ser localizado e hasheado
  (`run/logs/2026-07-17-3.log.gz`); aquela sessão específica não continha
  nenhuma linha `[HARVEST-PLAN]` (integração BFS ainda não ativa naquele
  log).
- `CLM-0018` (nova, `EXP-0003`): uma sessão **posterior**, com log bruto
  próprio (`run/logs/latest.log`/`debug.log`, hasheados), confirma a
  integração completa Mixin → adaptador → `ConnectedBlockFinder` →
  `HarvestPlan` funcionando em runtime real — um tronco isolado
  (`totalIncluded=1`) e uma cadeia vertical de 6 blocos
  (`totalIncluded=6`, `additionalCandidates=5`), ambos com
  `limitReached=false`; dois blocos não-tronco confirmados sem gerar
  plano. Escopo: classificação ainda pelo literal `17` e conectividade de
  seis vizinhos, vigentes naquela sessão (antes da refatoração para
  `BlockTags.LOGS`/`NeighborhoodPolicy` desta mesma tarefa).
- `CLM-0012`: núcleo de descoberta BFS puro (`core`), `PROVEN_WITHIN_SCOPE`
  via 32 testes JUnit 5 (20 originais + 12 de `NeighborhoodPolicyTest`) —
  implementado apenas na working tree do Harvester, ainda não commitado.
- `CLM-0013`: **`REFUTED`** — busca original case-sensitive não encontrou
  `Block.LOG`, que existe. Substituída por `CLM-0014`.
- `CLM-0014`–`CLM-0017`: `Block.LOG`/`Block.LOG.id` (constante mapeada do
  tronco vanilla); `BlockTags.LOGS` da StationAPI (cobre `minecraft:log`,
  decisão de adoção agora `DECIDED` em `Q0010`); limitação de tags por
  metadata (issue `StationAPI#234`, aberta); `null`/fake player não é
  contrato consolidado (issue `StationAPI#232`, aberta).
- `CLM-0018`: integração completa Mixin → adaptador → `ConnectedBlockFinder`
  → `HarvestPlan` funcional em runtime real, **sob o código anterior**
  (classificação por literal `17`, sem `NeighborhoodPolicy` explícita) —
  `PROVEN_WITHIN_SCOPE`, log bruto hasheado (`EXP-0003`).
- `CLM-0019` (nova, `EXP-0004`): a mesma integração, **após a refatoração**
  desta sessão — classificação por `BlockState.isIn(BlockTags.LOGS)` (sem
  literal `17` no adaptador) e `ConnectedBlockFinder.discover` recebendo
  `BlockGroupView`/`NeighborhoodPolicy` como dependências explícitas
  (`OrthogonalSixNeighborhood` como padrão transitório) — `PROVEN_WITHIN_SCOPE`,
  log bruto e saída de processo hasheados/verificados diretamente pela
  agente (processo `runClient` lançado em segundo plano sem timeout,
  encerrado por conta própria com `BUILD SUCCESSFUL`, não morto
  externamente). Um tronco isolado (`totalIncluded=1`) e uma cadeia
  vertical de 5 blocos (`totalIncluded=5`, `additionalCandidates=4`),
  ambos com `limitReached=false`; dois blocos não-tronco confirmados sem
  gerar plano; zero erros de Mixin do Harvester.

O auditor verifica estrutura e coerência, não verdade.

`Q0010` (tag semântica vs. ID literal para troncos) está
`DECIDED — Alternativa A adotada e implementada` (instrução direta do
proprietário em uma sessão anterior). `Q0011` (política de vizinhança —
6 vs. 26 vizinhos) está agora **também `DECIDED`**, em uma tarefa
posterior desta mesma sessão: `LegacyTwentySixNeighborhood` (26 vizinhos)
passou a ser a política padrão de produção do adaptador singleplayer
diagnóstico, substituindo `OrthogonalSixNeighborhood` (que permanece
implementada, testada, e disponível, apenas não é mais o padrão). A
seleção do padrão foi extraída para uma classe nova,
`client/DefaultHarvestNeighborhoodPolicy.java`, sem nenhum import de
Minecraft/StationAPI, especificamente para permanecer testável em unidade
pura sem iniciar o jogo. Detalhes completos, incluindo justificativa e
trade-off aceito, em `OPEN_QUESTIONS.md`.
- `CLM-0020` (nova, `EXP-0005`): sessão de runtime real posterior,
  especificamente desenhada para validar `LegacyTwentySixNeighborhood`
  como padrão de produção — confirma conexão somente por aresta
  (`origin=(-53,70,-39)`, candidato `(-54,71,-39)`, offset relativo
  `(-1,+1,0)`) e somente por vértice (`origin=(-53,70,-40)`, mesmo
  candidato, offset relativo `(-1,+1,+1)`), ambas com `totalIncluded=2,
  additionalCandidates=1`; e uma estrutura 2x2 completa
  (`totalIncluded=4, additionalCandidates=3`). O candidato de
  aresta/vértice permaneceu fisicamente no mundo até uma quebra manual
  posterior e independente, confirmando ausência de quebra automática.
  Log bruto e exit code (`0`) capturados diretamente pela agente
  (processo `runClient` em segundo plano, sem timeout, sem sinal de
  encerramento enviado). `PROVEN_WITHIN_SCOPE`. Esta é a primeira
  cobertura de runtime real para `LegacyTwentySixNeighborhood` como
  padrão de produção — `CLM-0018`/`CLM-0019` cobriam apenas sessões
  anteriores sob `OrthogonalSixNeighborhood`.
- `CLM-0021` (nova, `EXP-0006`): 8 sessões de runtime real validam o
  sistema de configuração autônomo (`config/harvester.properties`):
  arquivo ausente criado com os quatro padrões documentados
  (`enabled=true`, `maxChain=64`, `neighborhood=legacy_26`,
  `diagnosticLogging=false`); `maxChain` respeita o teto de 100
  (fallback isolado para 64 acima disso); `enabled=false` impede o
  discovery/BFS em si, não só a execução da cadeia (linha DEBUG
  explícita confirmada); `diagnosticLogging` isola exatamente os logs
  por candidato e os snapshots de durabilidade, preservando resumos;
  propriedades inválidas caem isoladamente no próprio padrão, no máximo
  um aviso cada, mesmo com múltiplas inválidas simultaneamente.
  `PROVEN_WITHIN_SCOPE`. Cenários de estrutura diagonal (B, D) dependem
  parcialmente de observação visual do operador, apoiada por contagem
  agregada de candidatos no log — ver limitações em `EXP-0006`.
- `CLM-0022` (nova, `EXP-0007`): ~15 sessões de runtime real validam a
  generalização de mineração em veios — troncos (`c:logs`) com
  prioridade sobre minério; minérios por tag específica exata
  (`c:ores/<material>`, nunca a tag genérica `c:ores` isolada); carvão,
  ferro, ouro, e redstone acesa formando cadeias multibloco isoladas por
  material (a maior, carvão, 35 blocos totais), nunca misturando
  materiais adjacentes; gate de ferramenta por
  `ItemStack.isSuitableFor` impedindo cadeia mineral com mão vazia ou
  ferramenta de nível insuficiente sem afetar a quebra manual; uma
  ferramenta quebrando no meio de uma cadeia mineral contando o bloco
  como sucesso e parando imediatamente; `maxChain`/`neighborhood`/
  `diagnosticLogging`/`harvestLogs`/`harvestOres` aplicados a minério
  com o mesmo comportamento já confirmado para tronco.
  `PROVEN_WITHIN_SCOPE` para o núcleo. Duas sub-afirmações com escopo
  mais restrito (`STRONG_INFERENCE`, não observação direta): cadeia
  multibloco de lápis (classificação confirmada, veio maior não
  encontrado) e participação independente de redstone apagada na mesma
  cadeia de uma acesa (tag compartilhada confirmada no código/dados da
  StationAPI, mas nenhuma redstone apagada apareceu como origem própria
  nos logs) — ver limitações em `EXP-0007`.
- `CLM-0023` (nova, `REFUTED`, `EXP-0008`): a hipótese de que a tranche
  de multiplayer opcional do Harvester causa o `NullPointerException`
  de handshake sob `online-mode=true` é refutada — uma matriz isolada
  2×2 (commit `BASE`=`7be5980` vs. árvore `CURRENT`) reproduziu o
  mesmo NPE nos quatro pareamentos, incluindo BASE↔BASE, onde nenhum
  dos dois lados contém código da tranche.
- `CLM-0024` (nova, `PROVEN_WITHIN_SCOPE`, `EXP-0008`): a causa real do
  NPE é um endpoint de autenticação legado vanilla pré-existente
  (`joinserver.jsp`, decomissionado), ativado apenas sob
  `online-mode=true`; `readLine()` retorna `null` e a chamada seguinte
  `equalsIgnoreCase` lança o NPE — bytecode 100% vanilla, sem
  StationAPI ou Harvester envolvidos. `online-mode=false` é agora
  precondição operacional documentada dos servidores locais/dev desta
  suíte, não requisito do protocolo do Harvester; nenhum workaround foi
  adicionado ao código.
- `CLM-0025` (nova, `PROVEN_WITHIN_SCOPE`, `EXP-0009`): a tranche 1 de
  multiplayer opcional (handshake `harvester:support`) funciona
  corretamente em runtime real sob `online-mode=false` — dois ciclos de
  conectar/desconectar/reconectar produziram handshakes independentes e
  corretos, sem vazamento de estado, com `multiplayerAllowed=false`
  preservado e sem nenhum pacote cliente→servidor do Harvester.
- `CLM-0026` (nova, `PROVEN_WITHIN_SCOPE`, `EXP-0009`, achado negativo
  independente do Harvester): um cliente vanilla (sem StationAPI) não
  completa login no servidor `CURRENT` — `ServerRegistrySynchronizer`
  (dependência StationAPI, módulo `station-registry-sync-v0`, não
  código do Harvester) envia sincronização de registro
  incondicionalmente a qualquer peer, com o guard `isModded()` presente
  no código-fonte mas comentado; o cliente sem StationAPI rejeita o
  pacote (`Bad packet id 254`) antes do login completar. Reproduziria
  identicamente no commit `BASE`, sem nenhuma tranche do Harvester.
- `CLM-0027` (nova, `PROVEN_WITHIN_SCOPE`, `EXP-0010`): consolida a
  matriz final de compatibilidade multiplayer — um cliente StationAPI
  sem Harvester conecta normalmente a um servidor `CURRENT`, recebe
  `harvester:support` (porque `isModded()` só prova presença da
  StationAPI) e o descarta silenciosamente (nenhum listener registrado
  em `MessageListenerRegistry`, mecanismo estrutural da StationAPI, não
  código do Harvester). Disassembly de `NetworkHandlerMixin.isModded()`,
  `ServerVanillaChecker`, `MessagePacket.apply`, e
  `MessageListenerRegistry` confirmou o mecanismo; runtime real (cliente
  `b1.7.3 - StationAPI Baseline`, servidor `CURRENT`) confirmou login,
  ~93s de sessão normal, sem `Bad packet id`, desconexão auto-iniciada.
  Substitui a formulação ambígua "cliente sem Harvester" pela
  terminologia de três vias (sem StationAPI / com StationAPI sem
  Harvester / com StationAPI e Harvester) em
  `minecraft-b1.7.3-harvester/docs/ARCHITECTURE.md`.
- `CLM-0028` (nova, `PROVEN_WITHIN_SCOPE`, `EXP-0011`, revisão
  retrospectiva): a tranche 2 de multiplayer opcional
  (`harvester:active`, estado por jogador, rate limit, lifecycle,
  observador de quebra) funciona corretamente — 194 testes
  automatizados; T1–T6 relidos (não reexecutados nesta tarefa de
  checkpoint), incluindo a correção do hook de desconexão comum
  (`ServerPlayNetworkHandlerDisconnectMixin`, motivada por T6) e a
  natureza puramente observacional do hook de quebra server-side (T5);
  o relato original de T4 não cumpriu o roteiro literal (uma única
  conexão confusa, já documentada como tal em `ARCHITECTURE.md`), e a
  revalidação isolada subsequente produziu dois ciclos independentes,
  cada um com exatamente 1 `true` aceito, 1 `false` aceito, 0
  duplicatas, 0 rejeições, 0 avisos. `CLM-0029` (nova, `STRONG_INFERENCE`,
  `EXP-0011`) isola separadamente a troca de dimensão, coberta apenas
  por unit test e inspeção de hook, não por runtime manual direto —
  mantida como claim distinta para preservar um único status
  epistemológico por claim (`CLM-0028` não inclui a troca de dimensão em
  seu próprio `PROVEN_WITHIN_SCOPE`). Uma correção textual foi feita
  durante a auditoria desta tarefa: o Javadoc de
  `ServerPlayerEntityDisconnectMixin` afirmava incorretamente que o
  registro usava `WeakHashMap`; a classe real sempre usou
  `IdentityHashMap` (consistente com `ARCHITECTURE.md`, que já
  descrevia isso corretamente) — apenas o comentário estava
  desatualizado, corrigido antes do commit.
- `CLM-0030` (nova, `PROVEN_WITHIN_SCOPE`, `EXP-0012`, revisão
  retrospectiva, sessão de release `1.0.0`): a tranche 3 de multiplayer
  opcional (execução server-authoritative da cadeia de quebra) funciona
  corretamente — 221 testes automatizados (27 novos/realocados sobre os
  194 pré-existentes); invariantes de arquitetura (`core`/`game` sem
  import de Minecraft/StationAPI/Fabric) reconfirmados diretamente nesta
  sessão; a única sessão guiada de runtime real (servidor dedicado +
  MultiMC) relida sem divergência encontrada — cadeia 5/5
  `CHAIN_COMPLETED` sem exceções, guard de reentrância confirmado (um
  único par plano/execução apesar de cinco reentradas internas). Esta
  claim fecha uma lacuna documental: o commit
  `3d590bbd5fa6b91beb23ea43c3c078018ab706ad` já existia, testado e
  validado, antes desta sessão, mas nunca havia sido registrado nesta
  governança. Base para a atualização da ADR 0002 para `Accepted`
  (Revision 5) na mesma sessão.

## Multiplayer opcional, tranche 2 (ADR 0004, `Accepted`)

`docs/decisions/0004-multiplayer-activation-protocol.md` consolida o
protocolo de ativação: multiplayer é opcional; mesmo JAR opera em
client/server quando StationAPI está presente; servidor é autoridade;
cliente envia somente um booleano de estado ativo, nunca coordenadas,
plano de BFS, material, ferramenta, drops ou resultados; suporte é
anunciado pelo servidor; ativação exige opt-in local por endpoint e
permissão do servidor; default seguro `multiplayerAllowed=false`; rate
limit fixo de 4 transições reais/s/jogador; estado transitório ligado à
identidade da instância do jogador; lifecycle com limpeza
determinística; hook observador validado antes de qualquer
implementação de quebra em cadeia multiplayer; nenhuma quebra adicional
multiplayer existia ainda no momento em que a tranche 2 foi aceita. Esta
ADR foi, naquele momento, um gate distinto da ADR 0002 (mecanismo de hook
de quebra), que então permanecia `Proposed` — aceitar esta ADR não
aceitava, por si só, a ADR 0002 nem autorizava uso ativo (não
observacional) de `tryBreakBlock`. A ADR 0002 foi posteriormente aceita
(`Revision 5`, 2026-07-22, sessão de release `1.0.0`) com base na
implementação e evidência da tranche 3 — ver "## Hook de quebra" acima.

## Questões conceituais — todas decididas (2026-07-17)

Uma consolidação exclusivamente documental fechou as 12 questões
conceituais de `OPEN_QUESTIONS.md` (`Q0001`–`Q0012`, incluindo `Q0012`,
nova, sobre compatibilidade de minérios de mods). Todas estão `DECIDED`
pelo proprietário. Texto completo, justificativas, e trade-offs aceitos em
`docs/operations/OPEN_QUESTIONS.md`; a política de multiplayer (`Q0008`) e
o ownership de drops (`Q0009`) também estão registrados em
`docs/decisions/0002-block-break-hook-selection.md`.

**Isso não muda a readiness da ADR 0002 abaixo** — a aceitação do
mecanismo de hook (qual método injetar) é um gate diferente da política de
ativação em multiplayer (`Q0008`), que já está decidida independentemente
de qual hook for aceito.

Nenhuma questão conceitual permanece aberta. Os gates que permanecem são
de implementação, auditoria, integração, ou validação experimental — não
decisões de produto:

- `Q0001`: auditoria formal de proveniência e criação do arquivo `LICENSE`
  (`RELEASE_BLOCKED`, não satisfeito — `docs/LICENSE_AUDIT.md` continua
  `LicenseRef-Harvester-Audit-Pending`);
- `Q0003`, `Q0005`–`Q0009`, `Q0012`: implementação de código (nenhuma
  nesta consolidação, que é exclusivamente documental);
- `Q0010`, `Q0011`: já implementados e testados em runtime real
  (`CLM-0019`, `CLM-0020`); testes adicionais (`limitReached=true`,
  `LegacyTwentySixNeighborhood` além do cenário já testado, multiplayer,
  servidor dedicado) permanecem pendentes, mas não reabrem a decisão.

## Arquitetura de módulos e Companion opcional (ADR 0003, `Accepted`)

Decisão de produto confirmada diretamente pelo proprietário, registrada em
`docs/decisions/0003-module-autonomy-and-optional-companion.md`: todo
módulo Better Beta deve ser autônomo — nenhum pode depender
obrigatoriamente de um futuro Better Beta Companion/Config Hub, Mod Menu
Babric, Glass Config API, Glass Networking, Prism Launcher, ou uma
biblioteca comum obrigatória em runtime. Babric/Fabric Loader é a única
plataforma obrigatória; StationAPI só é obrigatória quando o módulo
realmente precisar. Não implementar um addon gráfico separado por módulo
(rejeitado explicitamente). O Companion, se construído futuramente, é uma
camada cliente opcional de apresentação/configuração/diagnóstico, nunca uma
autoridade de gameplay — a direção de dependência é sempre
Companion → módulos, nunca o inverso.

**Política canônica de launcher (clarificação do proprietário)**: MultiMC
continua sendo o ambiente atual e oficial do Better Beta Program para
desenvolvimento, qualificação manual, e produção de evidências. Prism
Launcher não está sendo usado atualmente pelo projeto e não substitui o
MultiMC em nenhum procedimento existente — ele é apenas uma possível
alternativa opcional, sujeita a validação separada, nunca dependência ou
requisito. O texto anterior em `PLATFORM.md` e
`workspace-template/PROJECT_MEMORY.md` ("Prism Launcher is unsupported"/
"explicitamente rejeitado") foi corrigido para essa formulação — a
correção não significa que o Prism esteja em uso ou já possua o mesmo
status de qualificação do MultiMC.

O Companion **não é implementado agora** — 12 gates precisam ser
satisfeitos antes (estabilizar o Harvester e sua configuração, completar
quebra/drops/durabilidade/keybinding/multiplayer, testar servidor
dedicado, implementar mais dois módulos configuráveis, identificar
padrões reais, definir API mínima, provar compatibilidade com Mod
Menu/GCAPI, testar ausência completa e conflitos de classloader). Nenhum
código foi alterado por esta decisão.

## Bloqueios e pendências

Nenhum bloqueio remanescente para a ADR 0002 — aceita (`Revision 5`,
2026-07-22) nesta sessão de release. Não bloqueiam os probes (inalterado):

- servidor dedicado limpo fora do Loom;
- decisão sobre aquisição local de `fabric-docs`.

## Próxima ação

**`SUPERSEDED`** (ver nota no topo deste documento): a conclusão anterior
de que "Harvester está concluído para a versão inicial, `1.0.0`" e que o
programa poderia avançar para outro mod **não se sustenta mais**. O marco
de release final do Harvester foi reaberto; o estado publicado agora é
`1.0.0-beta.1` (`minecraft-b1.7.3-harvester` tag `v1.0.0-beta.1`, commit
`e71d9b849ebb279600d81ba596df69d727da6753`).

Todas as três tranches de multiplayer opcional (descoberta de suporte,
ativação por jogador, e execução server-authoritative da cadeia de
quebra) continuam implementadas, validadas, e registradas nesta
governança (`CLM-0025`, `CLM-0028`, `CLM-0030`) — essa evidência técnica
não é reaberta. ADR 0002 e ADR 0004 continuam ambas `Accepted` — decisões
funcionais válidas, também não reabertas. O que é reaberto é
exclusivamente o backlog necessário antes de uma versão `1.0.0` final:

1. investigar e integrar com a solução de configuração gráfica disponível
   para Babric/StationAPI (ativação, tecla configurável, limites,
   categorias);
2. consolidar os drops da cadeia no bloco originalmente quebrado pelo
   jogador (combinando pilhas compatíveis, respeitando o tamanho máximo
   normal, preservando o cálculo vanilla de drop);
3. exigir machado para iniciar a cadeia de troncos (mão não ativa);
4. permitir habilitar/desabilitar categorias e blocos específicos
   individualmente;
5. adicionar terra e cascalho subterrâneos, somente com pá (detecção de
   subsolo ainda sem decisão arquitetural);
6. adicionar folhas, somente com tesoura;
7. adicionar plantações completamente maduras, somente com enxada, nunca
   imaturas;
8. auditar outros gaps realmente relevantes antes da versão estável, sem
   expansão arbitrária de escopo.

Nenhum destes 8 itens está planejado em detalhe arquitetural — cada um
exige sua própria decisão de design antes de qualquer implementação
começar. Lista completa e contexto:
`minecraft-b1.7.3-harvester/docs/PRE_RELEASE_HANDOFF.md`.

Lacunas pontuais que continuam não bloqueando nem exigindo retrabalho,
permanecendo em backlog não bloqueador (distintas do backlog acima, que
é pré-requisito da versão final): cadeia multibloco de lápis,
participação independente de redstone apagada, e drops por log
confirmados por assert automatizado (todas com escopo registrado em
`CLM-0022`); rate limit de ativação multiplayer configurável (hoje fixo
em 4/s — pode ser resolvido junto do item 1 acima); servidor dedicado em
instalação limpa fora do Loom; o achado negativo `CLM-0026` (cliente
vanilla não completa login num servidor StationAPI atual) — dependência
externa da StationAPI, fora do escopo de correção deste repositório; e a
cobertura de troca de dimensão da tranche 2 (`CLM-0029`,
`STRONG_INFERENCE`: unit test + inspeção de hook, não runtime manual
direto). A matriz de compatibilidade multiplayer permanece completa e
validada (`CLM-0025`, `CLM-0026`, `CLM-0027`) — nenhuma validação
adicional de compatibilidade de cliente é necessária.
