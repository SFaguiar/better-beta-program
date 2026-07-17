# 2026-07-16 — Investigação do hook de quebra de bloco (Stage 0)

Status: **pesquisa e recomendação apenas — nenhuma implementação, Mixin, ou
mudança de comportamento foi realizada nesta sessão.** Aguarda aprovação
humana antes de qualquer código.

## Objetivo

Selecionar o ponto de interoperação para o futuro hook de "observar e, quando
ativado, expandir uma quebra de bloco iniciada legitimamente pelo jogador",
seguindo a ordem obrigatória do `AGENTS.md`/`docs/HOOKS.md`: API pública da
StationAPI → evento → callback/extensão estável → access widener → Mixin
mínimo. `@Overwrite` só como candidato rejeitado, salvo impossibilidade
comprovada.

## Requisitos funcionais considerados (já consolidados, não implementados)

Comportamento vanilla quando inativo; ativação por tecla remapeável; grupos de
log/minério configuráveis; ferramenta e tier corretos; conectividade por 26
vizinhos; limites de 8/16/32/64/100 blocos; durabilidade opcionalmente
proporcional; interrupção quando a ferramenta quebra; drops vanilla agregados
na origem; grupos de blocos configuráveis; compatibilidade cliente e servidor
dedicado; servidor autoritativo sempre que a arquitetura permitir. Nenhum
desses comportamentos foi implementado — servem apenas de critério de
avaliação dos candidatos.

## Fontes inspecionadas

1. `minecraft-b1.7.3-harvester/AGENTS.md`, `docs/ARCHITECTURE.md`,
   `docs/HOOKS.md`, `docs/PARITY_SPEC.md`, `docs/LEGACY_CONTAINMENT.md`,
   `docs/MIGRATION.md`.
2. `better-beta-program/docs/decisions/0001-canonical-catalog-and-profiles.md`
   (única ADR existente — não trata de hooks/Mixins).
3. `better-beta-program/docs/operations/OPEN_QUESTIONS.md` (Q0001, licença —
   não relacionada ao hook).
4. Worklogs mais recentes (`2026-07-16-foundation-qualification.md`,
   `2026-07-16-harvester-dev-test-gate-closure.md`,
   `2026-07-16-memory-consistency-checkpoint.md`,
   `2026-07-16-harvester-dev-test-evidence-completion.md`).
5. Código-fonte atual do Harvester (`src/main/java/.../platform`,
   `.../client`, `.../server`; `fabric.mod.json`; `harvester.mixins.json` —
   deliberadamente vazio).
6. Código-fonte qualificado da StationAPI em `_reference/stationapi`
   (módulos `station-flattening-v0`, `station-items-v0`, `station-tools-api-v1`,
   `station-blocks-v0`, `station-networking-v0`, `station-api-base`, e
   `stationapi-example-mod` como referência de uso).
7. Mappings Biny qualificadas em `_reference/babric/biny-mappings/mappings/b1.7.3.tiny`
   (Tiny v2, intermediary→named) e `_reference/babric/intermediary/mappings/b1.7.3.tiny`
   (Tiny v1, sem nomes descritivos).
8. `_legacy/harvester-remediation/docs/HOOK.md`, `DESIGN.md`, `SETUP.md`,
   `PROVENANCE.md`, `README.md`, `CHANGELOG.md` — **usados estritamente como
   prosa de comportamento e casos de borda, nunca como base de código**,
   conforme `LEGACY_CONTAINMENT.md` (citado abaixo) e `AGENTS.md`.

### Regra de contenção legada (citação exata, `LEGACY_CONTAINMENT.md`)

> "Objects reachable from that published tag still contain the historical
> sources. Full erasure would require destructive history replacement or
> repository deletion, which remains outside the approved policy. The tag and
> private bundle are evidence only and must never be used as the source base
> or a release artifact for Harvester 2.x."

Reforçado pelo `AGENTS.md` do Harvester: "Use the legacy implementation only
to extract behavior, edge cases, test criteria, and rejected alternatives into
prose." Nenhum arquivo de código legado foi copiado ou portado nesta pesquisa.

## O que já estava decidido antes desta pesquisa

`docs/HOOKS.md` já registrava o hook de "Block-break observation" como
**"Research pending"**, com evidência exigida: "Correct side, cancellation,
tool/block state, multiplayer authority." Não havia ADR nem decisão prévia
sobre o Mixin ou o ponto de injeção — apenas a ordem de preferência
procedural (`AGENTS.md`) e a proibição de `@Overwrite` sem ADR aprovada.

## Reconstrução do fluxo de quebra (nomes mapeados apenas — nenhum corpo de
método vanilla é reproduzido; apenas nomes de classe/método/assinatura e uma
descrição factual de uma linha por item)

### Cliente

- `net.minecraft.client.Minecraft.interactionManager : InteractionManager` —
  campo que referencia o gerenciador de interação ativo.
- `net.minecraft.client.InteractionManager` (base) —
  `processBlockBreakingAction(x,y,z,side)`, `breakBlock(x,y,z,direction): boolean`,
  `cancelBlockBreaking()`.
- `net.minecraft.client.SingleplayerInteractionManager extends InteractionManager` —
  especialização para singleplayer; campos de progresso de quebra
  (`blockBreakingProgress`, `breakingPosX/Y/Z`, etc.).
- `net.minecraft.client.MultiplayerInteractionManager extends InteractionManager` —
  especialização para multiplayer; mesmos campos de progresso, mais
  `networkHandler`.
- `net.minecraft.client.TestInteractionManager` — terceira variante, não
  instanciada em jogo normal (paralelo à `PlayerControllerTest` legada, já
  descartada).
- `net.minecraft.entity.player.PlayerEntity.canHarvest(Block): boolean` —
  checagem de tier, análoga direta ao `canHarvestBlock` legado.
- `net.minecraft.item.ItemStack.postMine(...)` /
  `net.minecraft.item.Item.postMine(...)` — hooks de durabilidade, análogos
  diretos de `onDestroyBlock`/`onBlockDestroyed` legados.

### Servidor

- `net.minecraft.server.network.ServerPlayerInteractionManager` — campo
  `interactionManager` em `ServerPlayerEntity`. Métodos:
  `onBlockBreakingAction(x,y,z,direction)`, `tryBreakBlock(x,y,z): boolean`,
  `finishMining(x,y,z): boolean`, `continueMining(x,y,z)`,
  `interactBlock(...)`, `interactItem(...)`. Campos:
  `blockBreakProgress`, `mining`, `miningX/Y/Z`, `world`, `player`.
- `net.minecraft.server.network.ServerPlayNetworkHandler` — contém
  `handlePlayerAction` (recebe o pacote de ação do jogador) e constrói o
  pacote de atualização de bloco enviado de volta ao cliente.
- `net.minecraft.world.World.setBlock(x,y,z,blockId): boolean` (com
  notificação de vizinhos) e variantes sem notificação — análogo direto do
  `setBlockWithNotify` legado.

### Rede

- `net.minecraft.network.packet.c2s.play.PlayerActionC2SPacket(action,x,y,z,direction)` —
  pacote cliente→servidor da ação de quebra/mineração (análogo do "Player
  Digging" clássico).
- `net.minecraft.network.packet.s2c.play.BlockUpdateS2CPacket` — pacote
  servidor→cliente confirmando o estado resultante do bloco.
- A StationAPI **não** encapsula esses pacotes vanilla em sua própria API de
  rede (`station-networking-v0` é um framework apenas para pacotes próprios de
  mods, registrados via `PacketTypeRegistry`) — `NOT_FOUND_IN_SEARCH` qualquer
  wrapper público para `PlayerActionC2SPacket`/`BlockUpdateS2CPacket`.

### Analogia com o hook legado

O hook legado (`_legacy/harvester-remediation/docs/HOOK.md`) usava
`net.minecraft.src.PlayerControllerSP.sendBlockRemoved(int,int,int,int)` como
único ponto de convergência para quebra instantânea e mineração seguindo,
**exclusivamente client-side/singleplayer** (documentado ali mesmo: "único
choke point ... em singleplayer"; `PlayerControllerMP` explicitamente fora de
escopo). Mapeamento para o código atual:

- `PlayerControllerSP` → **`SingleplayerInteractionManager`**
  (`STRONG_INFERENCE`: correspondência de papel/nome, não verificada por
  leitura de bytecode decompilado).
- **Diferença arquitetural relevante**: ao contrário da arquitetura legada
  (client-only), o Beta 1.7.3 mapeado hoje expõe uma classe servidor real e
  distinta mesmo em singleplayer — `ServerPlayerInteractionManager` — porque
  singleplayer roda um servidor integrado. Isso significa que, diferente do
  hook legado (que precisava de um edit de classe cliente e não tinha
  equivalente para servidor dedicado), **um hook no lado servidor hoje cobre
  singleplayer e multiplayer dedicado com o mesmo ponto de injeção**
  (`STRONG_INFERENCE`, baseado em arquitetura conhecida de servidor integrado
  do Beta; não verificado lendo o corpo do método).
- `PARITY_SPEC.md` já registra isso explicitamente como requisito novo, não
  herdado: "Harvester 1.x was single-player. Client/server authority and
  dedicated-server behavior for 2.x are new design requirements, not presumed
  parity."

## Sinal de risco de conflito (Mixins já existentes na StationAPI)

Toda classe/método candidato no lado servidor e cliente **já possui pelo
menos um Mixin da própria StationAPI**, principalmente em
`station-flattening-v0` e `station-items-v0`:

| Classe alvo | Método(s) já mixados pela StationAPI | Módulo |
|---|---|---|
| `SingleplayerInteractionManager` / `MultiplayerInteractionManager` (client) | `processBlockBreakingAction`, `getReachDistance`, `interactBlock` | `station-flattening-v0`, `station-items-v0` |
| `ServerPlayerInteractionManager` | `update`, `onBlockBreakingAction`, `continueMining`, `tryBreakBlock`, `interactBlock` | `station-flattening-v0`, `station-items-v0` |
| `ServerPlayNetworkHandler` | `handlePlayerAction`, `onPlayerInteractBlock` | `station-flattening-v0`, `station-items-v0`, `station-lifecycle-events-v0`, `station-dimensions-v0` |
| `Block` | `dropStacks`, `afterBreak`, `onStateReplaced`, `getDroppedItemId` | `station-flattening-v0`, `station-blocks-v0` |

Nenhum Mixin da StationAPI já presente re-posta um evento genérico de "bloco
quebrado" reutilizável — todos são plumbing interno (ajuste de dureza por
`BlockState`, correção de meta-shift, cancelamento via `preMine`). O único
evento de bus real relacionado é `BlockEvent.BeforeDrop` (cancelável, mas
dispara durante `dropStacks`, tarde demais e estreito demais para o requisito
de observar a quebra de blocos arbitrários de qualquer mod/vanilla).

## Matriz de candidatos

| # | Candidato | Classe/método | Lado | Momento | Cancelável | Jogador | Mundo | Bloco+meta | Ferramenta | Drops vanilla | Durabilidade | Risco recursão | Risco duplicação | Compat. multiplayer | Fragilidade a mappings | Depende de Mixin | Evidência | Classificação |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `BlockEvent.BeforeDrop` (StationAPI, já existe) | `station-flattening-v0/.../event/block/BlockEvent.java` | Server (dropStacks) | Durante o drop, após a remoção já ter ocorrido | Sim | Não diretamente | Sim (`World world`) | Sim (`x,y,z,meta`) | Não | Parcial (evento é sobre o drop em si) | Não | Baixo | Baixo | Desconhecida (não testado) | Baixa (é um evento estável) | Não (usa evento existente) | `PROVEN` (classe lida diretamente) | **Rejeitado** — dispara tarde e estreito demais; não dá o momento "bloco quebrado", só "drop sendo calculado" |
| 2 | `Item.preMine`/`StationItemStack.preMine` (StationAPI, já existe) | `station-items-v0/.../api/item/StationItemStack.java` | Client+Server | Antes da quebra iniciar | Sim (cancela a própria ferramenta) | Sim | Não direto | Sim | Sim (é por-item) | Não | Não | Baixo | Baixo | Desconhecida | Baixa | Não | `PROVEN` | **Rejeitado** — é um hook de cancelamento por item do próprio mod, não um observador de quebras de blocos/itens arbitrários |
| 3 | Mixin `@Inject` em `SingleplayerInteractionManager`/`MultiplayerInteractionManager.breakBlock`/`processBlockBreakingAction` (client) | `net.minecraft.client.*InteractionManager` | Client | Ao concluir a quebra do lado cliente | Configurável | Sim | Sim | Provavelmente (via callback local) | Sim | Não autoritativo | Não autoritativo | Baixo | **Alto** se replicado sem coordenação com o servidor | **Baixa** — client-only reintroduz exatamente a lacuna de autoridade que `PARITY_SPEC.md` marca como requisito novo | Média (2 classes cliente + Test variant) | Sim | `PROVEN` (classes/métodos existem; já mixados pela StationAPI nos mesmos métodos) | **Rejeitado como único hook** — não autoritativo; conflita com o requisito "servidor autoritativo sempre que a arquitetura permitir" |
| 4 | Mixin `@Inject` em `ServerPlayNetworkHandler.handlePlayerAction` | `net.minecraft.server.network.ServerPlayNetworkHandler` | Server | Recepção do pacote, antes do processamento completo | Sim | Sim (via `player` do handler) | Sim | Não confirmado neste ponto (`INCONCLUSIVE`) | Não confirmado | Não | Não | Baixo | Médio | Boa (server-autoritativo) | Média (nome de método confirmado só via Mixin de terceiros, não na mapping textual) | Sim | `PROVEN` que o método existe (Mixin da StationAPI o alvo); `INCONCLUSIVE` sobre estado do bloco neste ponto | **Fallback** — correto no lado, mas cedo demais/genérico (cobre também `onPlayerInteractBlock`); precisaria filtrar por tipo de ação sem constante nomeada confirmada |
| 5 | Mixin `@Inject` em `ServerPlayerInteractionManager.tryBreakBlock` (RETURN) | `net.minecraft.server.network.ServerPlayerInteractionManager` | Server (cobre singleplayer integrado e dedicado) | Após a quebra, tier, durabilidade e drop já resolvidos pela vanilla | Não necessário (observação pós-fato) | Sim (`this.player`) | Sim (`this.world`) | Capturável (via `@Local` do MixinExtras, a validar no experimento) | Capturável | Sim (já resolvido pela vanilla antes deste ponto) | Sim (já resolvido) | Baixo | Baixo–Médio (já há Mixin da StationAPI no mesmo método, em outro call-site) | **Boa** — mesmo ponto serve singleplayer (servidor integrado) e dedicado | Média (nome confirmado via Mixin de terceiros; papel exato do método não lido em bytecode) | Sim | `PROVEN` que o método existe; `STRONG_INFERENCE` sobre seu papel exato (não lido corpo do método) | **Preferencial** |
| 6 | Mixin `@Inject` em `ServerPlayerInteractionManager.finishMining` | mesma classe | Server | Papel exato não confirmado | — | — | — | — | — | — | — | Baixo (sem Mixin da StationAPI conhecido neste método específico) | Boa (mesmo raciocínio do #5) | Média | Sim | `PROVEN` que o método existe; `INCONCLUSIVE` se é chamado no fluxo normal de quebra de um único bloco | **Fallback** de #5, a validar no experimento se `tryBreakBlock` não for o ponto correto |
| 7 | Mixin `@Redirect`/`@Inject` em `Block.afterBreak` (mesmo call-site já usado pela StationAPI) | `net.minecraft.block.Block` | Server | Logo após a quebra, antes/durante o drop | — | Sim | Sim | Sim | Não direto | Sim (é onde o drop é calculado) | Não | Médio | **Alto** — StationAPI já redireciona este método/call-site (`stationapi_redirectAfterBreak`) | Boa | Média | Sim | `PROVEN` (Mixin da StationAPI já existe no mesmo call-site) | **Rejeitado** — risco de conflito concreto e direto com Mixin já existente no mesmo ponto exato |
| 8 | `@Overwrite` em qualquer classe acima | — | — | — | — | — | — | — | — | — | — | — | — | — | Sim | — | **Rejeitado por política** — proibido sem ADR aprovada separadamente; nenhuma impossibilidade dos candidatos acima foi demonstrada |

## Recomendação arquitetural

1. **Candidato preferencial**: Mixin `@Inject` no `RETURN` de
   `net.minecraft.server.network.ServerPlayerInteractionManager.tryBreakBlock(int,int,int)`,
   lado servidor (cobre singleplayer via servidor integrado e servidor
   dedicado com o mesmo ponto de injeção). Sinature exata dos parâmetros do
   evento a ser postado (mundo, jogador, posição, bloco/meta pré-remoção,
   resultado da checagem de tier) depende de validação empírica de quais
   variáveis locais estão disponíveis nesse ponto — a fazer no experimento
   mínimo, não nesta pesquisa.
2. **Candidato de fallback**: se `tryBreakBlock` não for o ponto correto (por
   exemplo, se a remoção efetiva ocorrer em `finishMining` ou em uma chamada
   posterior), usar `finishMining` como alvo alternativo — mesmo lado, mesmo
   raciocínio de cobertura singleplayer+dedicado, mas sem Mixin conhecido da
   StationAPI no mesmo método (risco de conflito menor).
3. **Candidatos rejeitados e motivo**:
   - `BlockEvent.BeforeDrop` — estreito demais (só o momento do drop) e tardio.
   - `Item.preMine` — hook de cancelamento por item, não observador geral.
   - Mixin client-side (`SingleplayerInteractionManager`/
     `MultiplayerInteractionManager`) — não autoritativo; conflita com o
     requisito de servidor autoritativo.
   - `ServerPlayNetworkHandler.handlePlayerAction` — lado correto, mas cedo e
     genérico demais (cobre também interação de bloco, não só quebra); mantido
     como fallback secundário caso `tryBreakBlock`/`finishMining` se mostrem
     inadequados.
   - `Block.afterBreak` — risco de conflito concreto e comprovado (StationAPI
     já redireciona o mesmo call-site).
   - `@Overwrite` — proibido por política sem ADR própria; nenhum candidato
     acima foi demonstrado impossível.
4. **Ponto exato de injeção, se o Mixin for inevitável** (é, dado que não
   existe API/evento público suficiente): `@Inject` no `tryBreakBlock`,
   `at = @At("RETURN")`, com `MixinExtras @Local` (já uma dependência
   qualificada do projeto, versão `0.5.0`) para capturar variáveis locais
   relevantes sem precisar de um segundo ponto de injeção — a validar no
   experimento.
5. **Invariantes que o código futuro deve preservar**:
   - Nunca disparar a extensão da quebra quando o resultado da checagem de
     tier for negativo (ferramenta inadequada) — mesma regra vanilla.
   - Nunca carregar ou gerar chunks fora dos já carregados (guarda
     equivalente ao `world.blockExists` legado, mapeado para o método
     correspondente atual — a confirmar no experimento).
   - Processar cada posição no máximo uma vez por ativação.
   - Interromper a cadeia imediatamente quando a ferramenta quebrar,
     preservando a mesma semântica vanilla de "ferramenta quebrou = parar".
   - Nunca modificar drops/durabilidade/blocos fora do fluxo já resolvido pela
     vanilla no bloco de origem — a extensão deve *reaplicar* a mesma lógica
     vanilla por bloco adicional, não reimplementá-la.
   - Servidor autoritativo: nenhuma decisão de gameplay (quais blocos
     quebram, quais drops, quanto de durabilidade) deve depender de estado
     enviado pelo cliente sem validação — alinhado a `docs/MODDING_STANDARDS.md`
     seção 6.
6. **Riscos**:
   - Conflito de ordem de Mixin com `station-flattening-v0`/`station-items-v0`
     no mesmo método (`tryBreakBlock`) — mitigar com prioridade de Mixin
     explícita e teste de compatibilidade dedicado.
   - Papel exato de `tryBreakBlock` vs `finishMining` não confirmado sem
     leitura de bytecode — risco de escolher o método errado; o experimento
     mínimo deve confirmar isso antes de qualquer lógica adicional.
   - Cobertura de singleplayer via servidor integrado é `STRONG_INFERENCE`,
     não `PROVEN` — deve ser confirmada com um teste manual em mundo
     singleplayer real antes de se assumir cobertura completa.
   - Nomes mapeados (`tryBreakBlock`, `finishMining`) vêm de um arquivo de
     mapeamento textual combinado com confirmação via Mixins de terceiros —
     não foi feita engenharia reversa adicional além disso.
7. **Testes necessários** (antes de qualquer merge de implementação):
   - Teste unitário isolável para qualquer lógica de domínio (BFS, grupos,
     limites) que não dependa do Minecraft.
   - Teste manual: quebra de bloco elegível com ferramenta correta, ativação
     desligada (comportamento vanilla puro).
   - Teste manual: quebra com ativação ligada, singleplayer.
   - Teste manual: quebra com ativação ligada, servidor dedicado + cliente
     remoto.
   - Teste de compatibilidade de Mixin: instância com `station-flattening-v0`
     e `station-items-v0` ativos (já o caso — StationAPI é dependência única).
   - Teste de borda: ferramenta quebra no meio da cadeia; blocos fora do
     grupo; blocos em chunk não carregado na borda do limite.
8. **Proposta de ADR**: ver
   `better-beta-program/docs/decisions/0002-block-break-hook-selection.md`
   (status: Proposed — aguardando aprovação humana).

## Plano do menor experimento possível (não executado nesta sessão)

Escopo estrito, conforme solicitado:
- Observar uma quebra de bloco (Mixin `@Inject` no candidato preferencial).
- Registrar um evento uma única vez (ex.: um log INFO com jogador/posição/
  bloco, nada além disso).
- Não quebrar blocos adicionais.
- Não alterar drops.
- Não alterar durabilidade.
- Não adicionar keybindings.
- Não criar configuração.
- Não implementar cadeia (BFS/flood-fill).

Critério de sucesso do experimento: o log aparece exatamente uma vez por
bloco quebrado, tanto em singleplayer quanto em servidor dedicado + cliente
remoto, sem exceção e sem efeito colateral observável no comportamento
vanilla.

## Arquivos que seriam modificados em uma implementação futura (não nesta sessão)

- `minecraft-b1.7.3-harvester/src/main/resources/harvester.mixins.json`
  (deixar de estar vazio; registrar o novo Mixin).
- Novo arquivo de Mixin em
  `minecraft-b1.7.3-harvester/src/main/java/io/github/sfaguiar/harvester/mixin/`
  (pacote atualmente só com `package-info.java`).
- Possível novo tipo de evento próprio do Harvester (não da StationAPI) em
  `.../core/` para desacoplar a lógica de domínio da integração Mixin,
  conforme `docs/ARCHITECTURE.md` ("game integration outside isolated domain
  logic").

## Conclusões

- **REFUTED**: a hipótese de que a StationAPI já expõe um evento/API pública
  suficiente para observar quebras de blocos arbitrários — busca exaustiva
  não encontrou nenhum.
- **PROVEN**: todas as classes/métodos candidatos no lado servidor e cliente
  já possuem ao menos um Mixin da StationAPI, a maioria em
  `station-flattening-v0`/`station-items-v0` — risco de conflito é concreto,
  não hipotético.
- **STRONG_INFERENCE**: um único Mixin server-side cobre singleplayer
  (servidor integrado) e servidor dedicado, ao contrário da arquitetura
  legada — não verificado por teste manual real ainda.
- **INCONCLUSIVE**: papel exato de `tryBreakBlock` vs `finishMining` no fluxo
  de quebra de um único bloco; disponibilidade de variáveis locais no ponto
  de injeção preferencial.
- **SUPERSEDED**: nenhuma decisão anterior existia sobre este hook —
  `docs/HOOKS.md` marcava "Research pending"; esta pesquisa é a primeira
  decisão registrada, sujeita a aprovação humana antes de execução.
