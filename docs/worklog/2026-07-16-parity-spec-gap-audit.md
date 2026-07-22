# 2026-07-16 — Auditoria de `PARITY_SPEC.md` contra requisitos funcionais explícitos

Status: **auditoria e reconciliação de documentação apenas — nenhuma
implementação de hook, Mixin, ou gameplay foi realizada.** Pré-requisito para
a implementação futura do hook de quebra de bloco.

## Objetivo

Tratar a documentação legada do Harvester 1.x (`_legacy/harvester-remediation`:
`README.md`, `CHANGELOG.md`, `docs/DESIGN.md`, `docs/HOOK.md`, e o próprio
código-fonte preservado) como **fonte de requisitos funcionais**, nunca como
prescrição arquitetural para o port Babric/StationAPI — conforme
`LEGACY_CONTAINMENT.md` e `AGENTS.md` ("Use the legacy implementation only to
extract behavior, edge cases, test criteria, and rejected alternatives into
prose"). Auditar `minecraft-b1.7.3-harvester/docs/PARITY_SPEC.md` contra 23
requisitos explícitos, registrar ambiguidades como `OPEN`, e só então
prosseguir com a implementação do hook.

## Nota sobre a fonte "README legado"

O `README.md` do repositório legado (`_legacy/harvester-remediation/README.md`)
trata exclusivamente de status de publicação e proveniência legal — não
descreve comportamento funcional. Os requisitos funcionais legados vêm de
`CHANGELOG.md`, `docs/DESIGN.md`, `docs/HOOK.md`, e do código-fonte
preservado (`mod_Harvester.java`, `HarvesterGroup.java`,
`GuiHarvesterConfig.java`), lidos diretamente nesta auditoria. Nenhum desses
arquivos foi copiado, portado, ou usado como base de código — apenas como
evidência de comportamento observável, por trecho citado, nunca como corpo de
método reproduzido além do já registrado em `docs/HOOK.md`/`docs/DESIGN.md`.

## Gap report

Classificação: **Coberto** (o requisito já está declarado corretamente em
`PARITY_SPEC.md`) / **Parcialmente coberto** (presente, mas incompleto ou
impreciso) / **Ausente** (não mencionado) / **Ambíguo** (mencionado, mas de
forma que admite mais de uma leitura, ou em conflito com evidência legada).

| # | Requisito | Classificação | Evidência e nota |
|---|---|---|---|
| 1 | Harvester é um vein-miner e tree-feller unificado | **Parcialmente coberto** | O spec lista o grupo de madeira e os 6 grupos de minério separadamente, mas nunca declara explicitamente que ambos os casos de uso (derrubar árvore, minerar veio) são servidos pelo **mesmo mecanismo unificado** (BFS 26-conectado sobre um grupo configurável). Isso é `PROVEN` no código legado: `HarvesterGroup`/`chainBreak` não distinguem "wood" de "ore" — é a mesma função para todos os grupos. |
| 2 | Ativação é hold-to-activate, não toggle | **Coberto** | `PARITY_SPEC.md`: "Chaining is active only while the configured activation key is held." Confirmado `PROVEN` no código: `onBlockHarvested` chama `Keyboard.isKeyDown(activationKey)` a cada quebra, sem estado de toggle. |
| 3 | Tecla padrão de ativação: V | **Coberto** | "The historical default activation key is V." `PROVEN`: `activationKey = Keyboard.KEY_V` (47). |
| 4 | Tecla padrão da tela de configuração: H | **Coberto** | "the historical default is H." `PROVEN`: `new KeyBinding("Harvester Config", Keyboard.KEY_H)`. |
| 5 | Com a tecla solta, quebra 100% vanilla | **Coberto** | "releasing the activation key preserves ordinary game behavior." `PROVEN`: `onBlockHarvested` retorna cedo se `!Keyboard.isKeyDown(activationKey)`, sem tocar em nada além do que a vanilla já fez. |
| 6 | Grupo de madeira: troncos de todas as espécies, com machado | **Parcialmente coberto** | "Logs form one wood group and require an appropriate axe." O requisito da ferramenta (machado) está coberto; a extensão explícita "todas as espécies" **não está declarada** e depende de uma ambiguidade registrada abaixo (`HarvesterGroup.contains` filtra por block ID, não por metadata — `PROVEN` que todas as variantes de metadata do mesmo ID encadeiam juntas no legado, mas isso nunca foi testado/declarado como requisito consciente). |
| 7 | Grupos independentes: madeira, carvão, ferro, ouro, diamante, redstone, lápis | **Coberto** | `PARITY_SPEC.md` lista exatamente os 7 grupos. `PROVEN` no array `GROUPS[]` do código legado. |
| 8 | Minérios exigem picareta e tier vanilla corretos | **Coberto** | "require an appropriate pickaxe... Vanilla harvest eligibility and tool tier remain authoritative." `PROVEN`: `group.needsPickaxe ? tool instanceof ItemPickaxe : ...` e `player.canHarvestBlock(block)` por bloco. |
| 9 | Ferramenta incapaz não inicia cadeia nem cria drops que vanilla não criaria | **Parcialmente coberto** | O spec cobre "não inicia cadeia" via "using an unsuitable tool... preserves ordinary game behavior", mas **não declara explicitamente** a garantia de drops — está implícita, não testável isoladamente. `PROVEN` no código: a checagem `rightTool`/`canHarvestBlock` ocorre **antes** de qualquer remoção ou cálculo de drop, então nenhum drop extra é gerado quando a ferramenta é inadequada — mas o spec deveria declarar isso como invariante própria, não apenas herdar da frase genérica. |
| 10 | Busca tridimensional pelos 26 vizinhos, incluindo diagonais | **Coberto** | "Blocks connected through faces, edges, or corners are treated as connected." `PROVEN`: triplo loop `dx,dy,dz` de -1 a 1, pulando `(0,0,0)` — exatamente 26 vizinhos. |
| 11 | Limites configuráveis: 8, 16, 32, 64, 100 | **Coberto** | "The legacy UI exposed limits 8, 16, 32, 64, and 100; the historical default was 64." `PROVEN`: `CHAIN_STEPS = {8,16,32,64,100}` em `GuiHarvesterConfig.java`, default `maxChain = 64`. |
| 12 | O limite inclui o bloco original ou só os extras? | **Ambíguo** | O texto atual diz "The configured maximum **bounds the amount of additional work**" — leitura natural: limite = blocos extras, excluindo o original. Isso **contradiz** o código legado, `PROVEN`: `int broken = 1; // the block vanilla already broke counts toward the limit`. O spec e o comportamento legado divergem. Ver ambiguidade registrada abaixo — decisão de design necessária para 2.x, independentemente da correção textual do spec. |
| 13 | Custo de durabilidade opcional por bloco extra | **Coberto** | "Optional durability cost is proportional to additional blocks processed." `PROVEN`: `if(costDurability) { held.onDestroyBlock(...); ... }` dentro do loop, uma vez por bloco extra. |
| 14 | Custo vanilla do bloco original permanece inalterado | **Parcialmente coberto** | Não declarado explicitamente como invariante própria. `PROVEN` no código: o hook (`onBlockHarvested`) dispara **depois** que a vanilla já processou completamente o bloco original (remoção, durabilidade, drop) — `chainBreak` só afeta blocos adicionais. O spec deveria declarar isso como garantia explícita, não deixar implícito. |
| 15 | Cadeia para assim que a ferramenta quebra | **Coberto** | "If the tool breaks, processing stops at the same boundary expected from ordinary tool use." `PROVEN`: `if(held.stackSize == 0) { ...; break outer; }`. |
| 16 | Drops usam lógica vanilla de cada bloco | **Coberto** | "Eligible chained blocks use the game's applicable harvesting and drop rules." `PROVEN`: `block.quantityDropped(...)`, `block.idDropped(...)`, `block.damageDropped(...)` por bloco. |
| 17 | Drops consolidados em stacks de tamanho máximo | **Coberto** | "Drops are consolidated into legal stack sizes near the initiating position." `PROVEN`: `addDrop`/`spawnDrops` mesclam por `(itemId, damage)` e dividem por `stack.getMaxStackSize()`. |
| 18 | Stacks nascem na posição do bloco inicial | **Parcialmente coberto** | O spec diz "**near** the initiating position" — a palavra "near" é mais fraca que o comportamento real, `PROVEN`: `spawnDrops(world, x, y, z, ...)` usa exatamente as coordenadas do bloco inicial, com o mesmo jitter de 0.7 que a vanilla usa para todo item dropado (não um espalhamento adicional do mod). O texto deveria dizer "at the initiating position, with the same positional jitter vanilla item drops use" em vez de "near". |
| 19 | Tela de configuração: grupos, remapeamento, limite, durabilidade | **Coberto** | "Configuration covers group enablement, activation key, chain limit, and optional durability cost." `PROVEN` em `GuiHarvesterConfig.java`: botões por grupo, captura de tecla, +/- de limite, toggle de durabilidade. |
| 20 | Configurações persistem entre sessões | **Ausente** | `PARITY_SPEC.md` não afirma que a persistência entre sessões é um requisito — apenas fala de "missing configuration uses defaults" e "invalid values must fail safely", que são sobre validação, não persistência. `PROVEN` no legado: `saveConfig()`/`MLProp` persistem em `config/mod_Harvester.cfg`, recarregado a cada início. Gap real: o spec deveria declarar persistência entre sessões como requisito comportamental explícito (sem prescrever caminho/formato de arquivo — ver item 22). |
| 21 | Folhas, replantio, remoção de copa etc. não são parity | **Ausente como declaração permanente** | O spec tem uma seção "Explicit non-goals **for the foundation increment**" listando "tree felling" como algo "not present **yet**" — isso é uma afirmação **temporal** (ainda não implementado), não uma declaração **permanente** de que extensões de tree-feller (decaimento de folha, replantio, remoção automática de copa) nunca fazem parte da paridade. O legado nunca implementou essas extensões (`docs/DESIGN.md` cita "Timber!" apenas como referência de viabilidade, "ultimately not used as a code base"), então a paridade correta é: o grupo de madeira encadeia troncos (vein-mining do tronco), mas **não** replanta, não remove folhas, e não faz nada além disso — isso precisa ser uma declaração permanente distinta da lista de não-objetivos temporários do incremento de fundação atual. |
| 22 | Caminho/formato do arquivo de config legado não é obrigatório | **Coberto (por omissão correta)** | `PARITY_SPEC.md` nunca menciona `config/mod_Harvester.cfg` nem o formato `Properties` — corretamente evita prescrever um detalhe de implementação legado como requisito. Nenhuma mudança necessária. |
| 23 | ModLoader/MCP/base-edit/`PlayerControllerSP.sendBlockRemoved` são contexto histórico, não decisão obrigatória | **Coberto** | A frase de abertura do spec já declara: "records externally observable Harvester 1.x behavior **without carrying forward its implementation**." Reforçado por `LEGACY_CONTAINMENT.md` e, na prática, pela ADR 0002 (que já escolhe um Mixin StationAPI server-side, não um base-edit client-side). Nenhuma mudança necessária além de, opcionalmente, tornar a frase ainda mais explícita quanto ao hook especificamente (feito na reconciliação abaixo). |

## Resumo por classificação

- **Coberto**: 2, 3, 4, 5, 7, 8, 10, 11, 13, 15, 16, 17, 19, 22, 23 (15 itens).
- **Parcialmente coberto**: 1, 6, 9, 14, 18 (5 itens).
- **Ausente**: 20, 21 (2 itens).
- **Ambíguo**: 12 (1 item, com conflito direto entre o texto do spec e o
  comportamento legado comprovado por código).

## Ambiguidades registradas como `OPEN`

As oito ambiguidades abaixo foram registradas em `OPEN_QUESTIONS.md` como
`Q0002`–`Q0009`. Resumo com a evidência já disponível desta auditoria (a
decisão de design em si permanece em aberto):

1. **Limite inclui o bloco inicial?** `PROVEN` que o legado inclui
   (`broken = 1`). O texto atual do spec ("additional work") sugere o
   contrário. Decisão de design para 2.x permanece aberta independentemente
   da correção textual.
2. **Troncos de espécies diferentes encadeiam entre si?** `PROVEN` que sim no
   legado (filtro por block ID, sem checagem de metadata). Decisão de design
   para 2.x aberta — StationAPI usa um sistema de `BlockState`/flattening que
   pode expor espécies de forma mais granular do que block ID cru.
3. **Ordem determinística do flood fill.** `PROVEN` que o legado é
   determinístico dado um estado de mundo fixo (fila FIFO + ordem fixa de
   `dx,dy,dz`), mas o spec não exige uma ordem específica — relevante para
   qual subconjunto de blocos é incluído quando o limite corta a busca no
   meio. Aberto se 2.x precisa replicar bit-a-bit a mesma ordem.
4. **Variantes de redstone (aceso/apagado).** `PROVEN` que o legado trata
   como um grupo com dois block IDs. Aberto se o sistema de `BlockState` da
   StationAPI deve unificar isso como um único bloco com estados, e como o
   grupo deve ser expresso na nova arquitetura.
5. **ID/metadata do lápis-lazúli.** Legado usa um único block ID sem
   filtragem de metadata (mesmo padrão de carvão/ferro/ouro/diamante) —
   nenhuma evidência de tratamento especial. Registrado `OPEN` por
   instrução explícita; suspeita é que não há caso especial real, mas isso
   deve ser confirmado antes da implementação.
6. **Custo exato de durabilidade e Unbreaking.** `PROVEN`: legado aplica
   exatamente uma chamada `ItemStack.onDestroyBlock` por bloco extra —o
   mesmo mecanismo vanilla usa por bloco, não um multiplicador customizado.
   Quanto a Unbreaking: `STRONG_INFERENCE` de que é inaplicável — Beta 1.7.3
   é anterior à introdução de encantamentos no jogo (mesa de encantamento
   veio em uma pré-release da Beta 1.9). Registrado `OPEN` por instrução
   explícita, com essa ressalva anotada.
7. **Multiplayer com tecla como estado apenas do cliente.** Sem precedente
   legado (mod era singleplayer-only; `spawnDrops` até tinha um guard
   `world.multiplayerWorld` que **desativava os drops inteiramente** em
   multiplayer). Requisito novo, sem base de paridade — aberto.
8. **Posição exata e ownership dos drops no servidor.** Mesma ausência de
   precedente — legado spawna diretamente no mesmo processo (side
   singleplayer). Aberto para a arquitetura servidor-autoritativa do 2.x.

## Conclusões

- **PROVEN**: o requisito #12 (limite inclui o bloco original) está em
  conflito direto entre o texto atual de `PARITY_SPEC.md` e o comportamento
  legado comprovado por leitura de código-fonte.
- **PROVEN**: requisitos #2–#5, #7, #8, #10, #11, #13, #15, #16, #17, #19,
  #22, #23 já estão corretamente cobertos pelo spec atual.
- **PROVEN**: requisitos #20 e #21 estão ausentes do spec atual como
  declarações comportamentais explícitas.
- **STRONG_INFERENCE**: Unbreaking é inaplicável por Beta 1.7.3 anteceder
  encantamentos — não verificado por teste direto no client desta versão.
- **SUPERSEDED**: nenhuma versão anterior deste gap report existia; esta é a
  primeira auditoria formal do `PARITY_SPEC.md` contra requisitos explícitos.

## Próxima ação exata

`PARITY_SPEC.md` foi reconciliado nesta mesma sessão para fechar os gaps
"Parcialmente coberto"/"Ausente"/"Ambíguo" identificados acima (ver commit
correspondente no repositório do Harvester). As oito ambiguidades permanecem
`OPEN` em `OPEN_QUESTIONS.md` (`Q0002`–`Q0009`) e devem ser resolvidas — ou
conscientemente aceitas como decisão de design registrada — antes ou durante
a implementação do hook de quebra de bloco (ADR 0002), não depois. Nenhuma
implementação de Mixin ou gameplay foi realizada nesta sessão.
