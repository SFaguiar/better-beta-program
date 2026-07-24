# 2026-07-17 — Consolidação documental das decisões conceituais do Harvester 2.x

Status: **exclusivamente documental**. Nenhum código Java foi alterado.
Nenhum commit foi feito em nenhum dos dois repositórios. Nenhuma
configuração funcional, GUI, ou networking foi implementada.

## Objetivo

Encerrar todas as questões conceituais registradas em `OPEN_QUESTIONS.md`
(`Q0001`–`Q0011`), registrar uma nova questão `Q0012` já decidida, e
sincronizar os documentos arquiteturais relacionados — sem reabrir nenhuma
decisão já tomada pelo proprietário, sem escolher alternativas diferentes
das confirmadas, e sem implementar código.

## Estado inicial

- `minecraft-b1.7.3-harvester`: branch `port/stationapi-v2`, HEAD
  `ee127c06c4377114dad54fcb9431a80fb6bf04a1`, confirmado por
  `git branch --show-current`/`git rev-parse HEAD` no início desta
  tarefa. `git status --short` mostrava exatamente o mesmo conjunto de
  alterações não commitadas já conhecido das tarefas anteriores
  (`harvester.mixins.json` modificado; núcleo `core/`, adaptador
  `client/`, e Mixin `mixin/client/` untracked) — preservado sem nenhuma
  alteração nesta tarefa.
- `better-beta-program`: branch `main`, HEAD
  `0731d0dba912bc74efc66f824bc8b2763752fe71` (confirmado no final da
  tarefa imediatamente anterior; a confirmação direta via `git` nesta
  tarefa foi impedida por indisponibilidade temporária do classificador
  de segurança do shell — ver nota abaixo). `git status --short` conhecido
  mostrava as alterações pendentes já registradas nas consolidações
  anteriores (`CLAIM_INDEX.md`, `CURRENT_STATE.md`, `OPEN_QUESTIONS.md`
  modificados; claims `CLM-0011`–`CLM-0020`, experimentos
  `EXP-0002`–`EXP-0005`, e cinco worklogs anteriores, todos untracked).

**Nota operacional**: durante boa parte desta tarefa, o shell (Bash e
PowerShell) reportou repetidamente "claude-sonnet-5 is temporarily
unavailable, so auto mode cannot determine the safety of Bash/PowerShell
right now" — uma indisponibilidade temporária de infraestrutura, não um
bloqueio de política. A leitura de arquivos (não afetada) confirmou o
conteúdo de todos os documentos consultados/editados. A confirmação final
via `git diff`/`git status` (seção "Validação" abaixo) foi obtida assim
que o shell voltou a responder, antes da entrega do relatório final —
nenhuma edição foi commitada, então a ausência temporária de confirmação
via shell não implica qualquer risco de estado git incorreto.

## Documentos consultados

- `better-beta-program/docs/operations/OPEN_QUESTIONS.md` (reescrito)
- `better-beta-program/docs/operations/CURRENT_STATE.md` (editado)
- `better-beta-program/docs/decisions/0002-block-break-hook-selection.md` (editado)
- `better-beta-program/docs/research/ADR_0002_SOURCE_READINESS.md` (lido, sem alteração — trata de readiness do hook/injector, gate distinto das decisões conceituais desta consolidação)
- `better-beta-program/docs/research/HARVESTER_AUDIT.md` (lido, sem alteração)
- `minecraft-b1.7.3-harvester/docs/PARITY_SPEC.md` (editado)
- `minecraft-b1.7.3-harvester/docs/ARCHITECTURE.md` (lido, sem alteração — não contém nenhuma das afirmações obsoletas em escopo)
- `minecraft-b1.7.3-harvester/docs/LICENSE_AUDIT.md` (lido, sem alteração — confirma `LicenseRef-Harvester-Audit-Pending` ainda vigente)
- `minecraft-b1.7.3-harvester/docs/LEGACY_CONTAINMENT.md` (lido, sem alteração)
- `_reference/platform/stationapi-release/station-blocks-v0/.../BlockTags.java` (lido, para verificar `REDSTONE_ORES`/`LAPIS_ORES`/`ORES` — ver seção "Verificação técnica" abaixo)

## Verificação técnica (leitura de código, sem alteração)

Antes de registrar `Q0005`/`Q0006`/`Q0012` como decisões que citam tags
específicas da StationAPI, esta consolidação verificou por leitura direta
que essas tags realmente existem na versão pinada (`2.0.0-alpha.6.2`),
para não apresentar uma decisão do proprietário como se também fosse um
fato técnico não verificado:

```
_reference/platform/stationapi-release/station-blocks-v0/src/main/java/net/modificationstation/stationapi/api/registry/tag/BlockTags.java:55
    ORES = of("c:ores"),
:56  COAL_ORES = of("c:ores/coal"),
:57  DIAMOND_ORES = of("c:ores/diamond"),
:58  GOLD_ORES = of("c:ores/gold"),
:59  IRON_ORES = of("c:ores/iron"),
:60  LAPIS_ORES = of("c:ores/lapis"),
:61  REDSTONE_ORES = of("c:ores/redstone"),
```

Confirmado: `LAPIS_ORES`/`c:ores/lapis` e `REDSTONE_ORES`/`c:ores/redstone`
existem como constantes reais. A tag guarda-chuva `ORES`/`c:ores` também
existe, confirmando que a regra de `Q0012` ("nunca considerar dois blocos
equivalentes apenas por pertencerem a `c:ores`") se aplica a uma tag real,
não hipotética. Materiais de mods citados como exemplo em `Q0012`
(`c:ores/copper`, `/tin`, `/silver`, `/uranium`) não foram confirmados na
StationAPI pinada em si (que só define os materiais vanilla acima) — isso
foi registrado explicitamente em `OPEN_QUESTIONS.md` como uma
generalização de convenção de nomenclatura, não como fato verificado.
Esta verificação é leitura de código já existente, não uma alteração;
nenhuma nova claim empírica foi criada só para registrar isso, conforme a
regra explícita desta tarefa.

## Questões fechadas

`Q0001`–`Q0011` (já existentes, reclassificadas de `OPEN`/mistura de
`PROVEN`/`OPEN` para `DECIDED`) e `Q0012` (nova, já registrada como
`DECIDED`). Texto completo de cada decisão, incluindo justificativas e
trade-offs, em `docs/operations/OPEN_QUESTIONS.md`. Resumo:

- `Q0001`: `0BSD` para código novo; `RELEASE_BLOCKED` preservado como
  bloqueio operacional separado (auditoria de proveniência não concluída,
  nenhum arquivo `LICENSE` criado).
- `Q0002`: o limite (`maxChain`) inclui o bloco original.
- `Q0003`: grupo semântico único `c:logs`.
- `Q0004`: paridade exata de ordem do flood fill do legado (confirmada
  por leitura de código já implementado, sem alteração).
- `Q0005`: `c:ores/redstone`.
- `Q0006`: `c:ores/lapis`, sem tratamento especial.
- `Q0007`: uma operação de desgaste vanilla-equivalente por bloco
  adicional; Unbreaking `NOT_APPLICABLE`.
- `Q0008`: multiplayer opt-in por servidor, padrão desativado, aviso
  obrigatório, servidor autoritativo, pacote booleano, rate limit —
  texto completo replicado em `OPEN_QUESTIONS.md` e na ADR 0002.
- `Q0009`: drops individuais, produzidos exclusivamente pela autoridade
  do mundo, nunca consolidados.
- `Q0010`: `BlockTags.LOGS` — já implementado e testado em runtime real
  (`CLM-0019`); trechos obsoletos que ainda descreviam "ausência de
  implementação" foram removidos onde encontrados.
- `Q0011`: `LegacyTwentySixNeighborhood` como padrão — já implementado e
  testado em runtime real (`CLM-0020`); trechos obsoletos que ainda
  descreviam "nenhuma política implementada"/"código fixo em seis
  vizinhos" foram removidos onde encontrados.
- `Q0012` (nova): grupos de minério de mods por `c:ores/<material>`, com
  fallback conservador para a mesma identidade registrada quando só a tag
  guarda-chuva `c:ores` estiver presente.

## Regra epistemológica aplicada

Todos os campos `Estado` das questões usam `DECIDED`, nunca `PROVEN`/
`PROVEN_WITHIN_SCOPE` — essas classificações continuam exclusivas de
claims/experimentos do ledger (`docs/knowledge/`). Onde uma questão já
tratava um fato de comportamento legado como `PROVEN` (`Q0002`, `Q0003`,
antes desta consolidação), esse fato permanece citado como evidência de
apoio, mas o `Estado` da questão em si passou a usar `DECIDED`. Nenhuma
claim empírica nova foi criada apenas para registrar uma decisão do
proprietário.

## Alterações em `PARITY_SPEC.md`

- Seção "Eligible blocks and tools": referências a decisões abertas
  (`Q0003`, `Q0005`, `Q0006`) substituídas por texto `Decided`, citando a
  regra semântica de tags e a implementação já existente para `Q0003`.
- Seção "Chain behavior": frase ambígua sobre o limite contar apenas
  "additional work" removida — texto agora afirma diretamente que o
  limite é total, incluindo a origem (`Q0002`, `Decided`). Ordem do flood
  fill: texto agora afirma a paridade exata exigida (`Q0004`, `Decided`),
  com nota de que `LegacyTwentySixNeighborhood` já segue essa ordem
  (confirmado por leitura de código nesta consolidação).
- Seção "Drops and durability": a frase antiga descrevendo drops
  **consolidados** foi removida e substituída pela decisão real (`Q0009`,
  `Decided`) — drops individuais, nunca consolidados, produzidos pela
  autoridade do mundo através do fluxo normal de quebra. Durabilidade:
  texto expandido com o contrato completo de `Q0007` (`Decided`).
- Seção "Reliability and sides": texto que descrevia `Q0008`/`Q0009` como
  questões totalmente abertas substituído por um resumo das decisões,
  com referência à ADR 0002 e a `OPEN_QUESTIONS.md` para o texto
  completo.
- Seção "Explicit non-goals for the foundation increment": "drop
  consolidation" removido da lista de lacunas temporárias — não é uma
  lacuna temporária, é uma decisão permanente (`Q0009`).

## Alterações na ADR 0002

- Campo de readiness novo: "multiplayer activation policy (Q0008):
  `DECIDED`", explicitamente separado da readiness do hook/injetor
  (inalterada — `Proposed`, `READY_FOR_MINIMAL_EXPERIMENT`,
  `PROVISIONAL UNTIL EXPERIMENT`).
- Nova seção "## Multiplayer activation policy (Q0008, confirmed)":
  texto completo da política (liberdade do jogador, padrão seguro, aviso
  obrigatório com o texto exato, autoridade do servidor com a fórmula
  `effectiveActive`, networking, validação/rate-limit, segurança/
  privacidade, e relação com `Q0009`).
- "Related records" e "Historical note" atualizados para citar
  `OPEN_QUESTIONS.md` e este worklog, deixando explícito que esta adição
  não muda o `Status: Proposed` da ADR nem sua regra de aceitação apenas
  por experimento.
- **Nenhuma ADR nova foi criada** — a 0002 já era o registro oficial do
  hook e da autoridade cliente/servidor, conforme instruído.

## Gates operacionais remanescentes

- `Q0001`: auditoria formal de proveniência + criação do arquivo
  `LICENSE` (`RELEASE_BLOCKED`, não satisfeito nesta consolidação).
- `Q0003`, `Q0005`–`Q0009`, `Q0012`: implementação de código (nenhuma
  nesta tarefa, que é exclusivamente documental).
- `Q0010`/`Q0011`: já implementados; testes de runtime adicionais
  (`limitReached=true`, `LegacyTwentySixNeighborhood` em cenários não
  testados, multiplayer, servidor dedicado) continuam pendentes, sem
  reabrir a decisão.
- Aceitação da ADR 0002 (hook/injetor): dois experimentos mínimos
  controlados ainda não executados — gate distinto, inalterado por esta
  tarefa.

## Inconsistências ou textos obsoletos removidos

- `PARITY_SPEC.md`: frase "bounds the amount of additional work" (Q0002);
  frase descrevendo drops consolidados (Q0009); referências a `Q0003`/
  `Q0005`/`Q0006`/`Q0008`/`Q0009` como questões totalmente abertas sem
  menção às decisões já tomadas; "drop consolidation" listado como lacuna
  temporária.
- `OPEN_QUESTIONS.md`: mistura de `PROVEN`/`OPEN` nos campos `Estado` de
  `Q0002`/`Q0003` (agora `DECIDED`, com o fato legado preservado como
  evidência, não como estado da questão).

Nenhum outro texto obsoleto foi encontrado em `ARCHITECTURE.md`,
`ADR_0002_SOURCE_READINESS.md`, `HARVESTER_AUDIT.md`, `LEGACY_CONTAINMENT.md`,
ou `LICENSE_AUDIT.md` que contradissesse as decisões desta consolidação —
nenhum desses arquivos foi alterado.

## Validação

Ver o relatório final desta tarefa para o resultado exato de:
`git diff --check`, `git status --short`, `git diff --stat`,
`git diff --name-status` (ambos os repositórios), e o auditor do
knowledge ledger — todos executados assim que o shell voltou a responder,
antes da entrega do relatório.

## O que não foi feito nesta tarefa (por instrução explícita)

Nenhuma alteração de código Java. Nenhuma configuração funcional. Nenhuma
GUI. Nenhuma implementação de networking. Nenhum arquivo `LICENSE`
criado. Nenhuma auditoria de proveniência declarada concluída. Nenhum
commit ou push.

## Próxima ação exata

Nenhuma decisão conceitual permanece pendente para o Harvester 2.x. Os
próximos passos são gates de implementação/auditoria já listados acima —
cada um exige autorização e escopo próprios, não decididos por esta
tarefa.
