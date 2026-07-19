# Current State — Better Beta Program

- Última revisão documental: 2026-07-19
- Estado observado antes deste checkpoint:
  - `better-beta-program`: `7955146`
  - `minecraft-b1.7.3-harvester`: `5011f0c`
- Consulte `git rev-parse HEAD` para os HEADs atuais. Este documento não deve
  tentar declarar o commit que o contém.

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
- Não implementado: `harvester:active` (C2S), estado ativo por
  jogador, hook de quebra server-side, BFS server-side, servidor
  dedicado com a mecânica de gameplay do Harvester. Próxima etapa
  planejada (ver `## Próxima ação`).

## Hook de quebra

A ADR 0002 permanece `Proposed`.

A fonte pinada sustenta dois candidatos fortes:

- singleplayer:
  `SingleplayerInteractionManager.breakBlock(IIII)Z`;
- servidor:
  `ServerPlayerInteractionManager.tryBreakBlock(III)Z`.

A fonte da StationAPI demonstra que ambos contêm operações relevantes, mas
não prova unicidade de runtime nem valida definitivamente `RETURN`.

Readiness atual:

- arquitetura candidata: `READY_FOR_MINIMAL_EXPERIMENT`;
- injector, captura e prioridade: `PROVISIONAL UNTIL EXPERIMENT`;
- ADR aceita: não.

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

Bloqueiam aceitar a ADR (mecanismo de hook — gate distinto das questões
conceituais acima):

- dois experimentos mínimos controlados ainda não executados;
- ausência de bytecode preservado dos métodos candidatos;
- cobertura e unicidade dos hooks não observadas em runtime.

Não bloqueiam os probes:

- servidor dedicado limpo fora do Loom;
- decisão sobre aquisição local de `fabric-docs`.

## Próxima ação

A tranche 1 de multiplayer opcional (descoberta de suporte) está
implementada, validada e commitada (`CLM-0025`, `EXP-0009`,
`5011f0c4098ba3ddc4cdc5f23ac1c3ea77088153`). A próxima tranche, ainda
não iniciada:

1. implementar `harvester:active` (C2S) — pacote cliente→servidor de
   transição de estado, só após `SUPPORT_AVAILABLE_ENABLED`;
2. criar o estado transitório por jogador (`Map<ServerPlayerEntity,
   HarvesterPlayerState>`, identidade por instância, não `UUID` — ver
   "Per-player server state (design)" em `ARCHITECTURE.md`);
3. aplicar o rate limit fixo de 4 transições/s/jogador (já `DECIDED`,
   não configurável nesta versão);
4. validar a limpeza de lifecycle (login, disconnect, respawn,
   mudança de dimensão) em runtime real;
5. observar o hook `ServerPlayerInteractionManager.tryBreakBlock` (log
   apenas, sem executar cadeia) — Spike 7 da lista "Minimal
   experiments" em `ARCHITECTURE.md`, ainda não executado;
6. criar a ADR dedicada de multiplayer somente após o hook de quebra
   ser validado em runtime — ADR 0002 permanece como está até lá.

Lacunas pontuais que não bloqueiam esta próxima tranche: cadeia
multibloco de lápis, participação independente de redstone apagada, e
drops por log (todas com escopo registrado em `CLM-0022`); e o achado
negativo `CLM-0026` (cliente vanilla não completa login num servidor
StationAPI atual) — dependência externa da StationAPI, fora do escopo
de correção deste repositório. A matriz de compatibilidade multiplayer
está agora completa e validada (`CLM-0025`, `CLM-0026`, `CLM-0027`) —
nenhuma validação adicional de compatibilidade de cliente é necessária
antes de iniciar a próxima tranche.
