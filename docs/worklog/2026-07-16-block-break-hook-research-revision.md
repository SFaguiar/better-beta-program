# 2026-07-16 — Revisão da investigação do hook de quebra de bloco: correção de premissa arquitetural

Status: **pesquisa e recomendação apenas — nenhuma implementação, Mixin, ou
mudança de comportamento foi realizada.** Este documento corrige e substitui
a conclusão de cobertura de `2026-07-16-block-break-hook-research.md`, sem
reescrever esse worklog original (registro histórico preservado). A matriz de
candidatos e a ADR 0002 são revisadas a partir daqui.

## Erro identificado

O worklog original (`2026-07-16-block-break-hook-research.md`) classificou
`ServerPlayerInteractionManager.tryBreakBlock` como um candidato que cobre
**tanto singleplayer quanto servidor dedicado com o mesmo ponto de injeção**,
sob a premissa de que o Beta 1.7.3 já teria um servidor integrado em
singleplayer (como versões modernas do Minecraft têm). **Essa premissa está
errada.**

- **`REFUTED`**: Minecraft Java Edition Beta 1.7.3 **não possui servidor
  integrado (`IntegratedServer`) em singleplayer**. O conceito de "singleplayer
  roda um servidor interno" só foi introduzido na Java Edition **1.3.1**,
  várias versões depois do Beta 1.7.3.
- **`PROVEN`** (busca direta nas mappings Biny qualificadas,
  `_reference/babric/biny-mappings/mappings/b1.7.3.tiny`): nenhuma classe
  `IntegratedServer`, `LocalServer`, ou `InternalServer` existe neste
  mapeamento. A única classe de servidor (`net/minecraft/server/MinecraftServer`)
  é a mesma usada pelo servidor dedicado standalone.
- Consequência direta: `ServerPlayerInteractionManager` **não é instanciado em
  singleplayer** no Beta 1.7.3 — só existe quando há uma conexão de rede real
  (servidor dedicado, ou uma instância hospedando LAN). Ele **não é** um
  ponto único de cobertura para os dois contextos.

## Correção 1 — reclassificação do candidato original

`ServerPlayerInteractionManager.tryBreakBlock` passa a ser classificado
exclusivamente como candidato do **caminho multiplayer/servidor dedicado**.
Não cobre singleplayer sob nenhuma circunstância no Beta 1.7.3.

## Correção 2 — investigação separada do caminho singleplayer local

Investigação direta do código-fonte da StationAPI (não apenas nomes/mappings)
confirma, com evidência de código, o equivalente mapeado de
`PlayerControllerSP.sendBlockRemoved` para singleplayer:

**`net.minecraft.client.SingleplayerInteractionManager.breakBlock(int x, int y, int z, int distance): boolean`**

Evidência (`PROVEN`, lida diretamente em
`_reference/stationapi/station-flattening-v0/src/main/java/net/modificationstation/stationapi/mixin/flattening/client/SingleplayerInteractionManagerMixin.java`):

- A StationAPI já mixa este método exato com:
  - `@Inject` logo antes da chamada interna a `InteractionManager.breakBlock`
    (shift `BEFORE`), cacheando o `BlockState` do bloco **antes** da remoção;
  - `@Redirect` em `ClientPlayerEntity.canHarvest(...)` — checagem de tier,
    inteiramente client-side;
  - `@Redirect` em `Block.afterBreak(...)` — é aqui que o drop é disparado
    (via o `BlockMixin.dropStacks`/`BeforeDrop` já mapeado na pesquisa
    original);
  - `@Inject` em `@At("RETURN")` — limpa o cache.
- **Toda a resolução acontece dentro deste único método client-side**: não há
  nenhum pacote de rede envolvido, nenhuma classe servidor tocada. Isso
  confirma, por código (não por inferência de nome), que este é o ponto de
  convergência real para singleplayer no Beta 1.7.3 — o análogo funcional
  direto do antigo `PlayerControllerSP.sendBlockRemoved`, e não apenas um
  "parente por nome" como a pesquisa original presumiu.
- **Correção de classificação**: esta correspondência é agora `PROVEN` (lida
  em código), não mais `STRONG_INFERENCE` como no worklog original.

Em contraste, `net.minecraft.client.MultiplayerInteractionManager` (mixado em
`MultiplayerInteractionManagerMixin.java`) **só redireciona o cálculo de
dureza/velocidade** (`Block.getHardness` em `attackBlock`/
`processBlockBreakingAction`) — não toca `canHarvest`, não toca
`Block.afterBreak`, não resolve a quebra localmente. Isso confirma
(`PROVEN`, por ausência de mixin equivalente) que, no cliente multiplayer, a
decisão de quebra é **inteiramente delegada ao servidor**; o cliente só prevê
visualmente o progresso.

## Dois fluxos reconstruídos

Nomes mapeados apenas — nenhum corpo de método vanilla é reproduzido além do
já registrado no worklog original.

### Fluxo singleplayer (client-only, sem rede)

1. **Início da quebra**: `SingleplayerInteractionManager.processBlockBreakingAction(x,y,z,side)` /
   `attackBlock(x,y,z,side)` — acompanha o progresso de mineração
   (`blockBreakingProgress`, `breakingDelayTicks`, etc., campos já mapeados).
2. **Conclusão**: `SingleplayerInteractionManager.breakBlock(x,y,z,distance): boolean`
   — chamado quando o progresso atinge o limite. Retorna `true` em sucesso.
3. **Remoção local**: dentro do mesmo método, delega a
   `InteractionManager.breakBlock` (superclasse) para a remoção efetiva no
   `World` local — sem pacote de rede.
4. **Drops**: `Block.afterBreak(World, PlayerEntity, x, y, z, BlockState, meta)`,
   chamado dentro do mesmo método (`PROVEN` via o `@Redirect` da StationAPI
   neste exato call site) — aciona `Block.dropStacks`/`BeforeDrop`.
5. **Dano da ferramenta**: `ItemStack.postMine(...)`/`Item.postMine(...)` —
   parte do corpo vanilla do método, não tocado por nenhum Mixin da
   StationAPI (nenhum redirect encontrado sobre isso neste método).

Tudo isso acontece em uma única chamada de método, no processo do cliente,
sem qualquer participação de rede ou classe servidor.

### Fluxo multiplayer / servidor dedicado (cliente-servidor)

1. **Pacote cliente→servidor**: `net.minecraft.network.packet.c2s.play.PlayerActionC2SPacket(action, x, y, z, direction)`,
   enviado pelo `MultiplayerInteractionManager` via seu `networkHandler`
   quando o progresso de quebra é concluído no cliente (o cliente não decide
   sozinho — apenas envia a intenção).
2. **Validação no servidor**: `net.minecraft.server.network.ServerPlayNetworkHandler.handlePlayerAction(PlayerActionC2SPacket)`
   recebe o pacote e despacha para o gerenciador de interação do jogador.
3. **`ServerPlayerInteractionManager`**: `onBlockBreakingAction(x,y,z,direction)` →
   `tryBreakBlock(x,y,z): boolean` — aqui, `PROVEN` via
   `class_70Mixin.java` da StationAPI, ocorre exatamente o mesmo padrão do
   lado servidor: cache do `BlockState` antes da remoção, `@Redirect` em
   `PlayerEntity.canHarvest(...)` (tier check, agora server-side), `@Redirect`
   em `Block.afterBreak(...)` (drops), limpeza do cache no `@At("RETURN")`.
4. **Remoção**: efetiva no `ServerWorld`, autoritativa.
5. **Drops**: mesmo `Block.afterBreak`/`dropStacks`, agora resolvido
   server-side.
6. **Atualização enviada ao cliente**: dentro do mesmo `tryBreakBlock`, a
   StationAPI já redireciona a construção do pacote de resposta
   (`@Redirect` no `NEW` de `BlockUpdateS2CPacket`, substituindo por
   `FlattenedBlockChangeS2CPacket`) — confirma que o servidor envia de volta
   a atualização de estado do bloco a todos os clientes observando.

## Correção 3 — matriz de candidatos revisada

| # | Candidato | Classe/método | Cobertura real | Momento | Cancelável | Bloco/meta antes da remoção | Depende de campo privado StationAPI | Risco de ordenação com Mixin StationAPI | Evidência | Classificação |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `BlockEvent.BeforeDrop` (StationAPI) | `station-flattening-v0` | Nenhum contexto sozinho (dispara em ambos os lados, mas tarde/estreito) | Durante o drop | Sim | Não (é sobre o drop, não a quebra) | Não | Baixo | `PROVEN` | Rejeitado (mantido da pesquisa original) |
| 2 | `Item.preMine` (StationAPI) | `station-items-v0` | Ambos os lados, mas só cancelamento por item próprio | Antes da quebra | Sim (cancela) | Sim | Não | Baixo | `PROVEN` | Rejeitado (mantido) |
| 3 | Mixin `@Inject(RETURN)` em `SingleplayerInteractionManager.breakBlock` | `net.minecraft.client.SingleplayerInteractionManager` | **Client singleplayer exclusivamente** — não existe em multiplayer, não existe em servidor dedicado | Após remoção+tier+drop já resolvidos localmente | Não necessário | Sim, com Mixin próprio (ver Correção 4) | Não (ver Correção 4) | Baixo–Médio (StationAPI já injeta em `@At("RETURN")` do mesmo método) | `PROVEN` (lido em código) | **Preferencial para singleplayer** |
| 4 | Mixin `@Inject(RETURN)` em `ServerPlayerInteractionManager.tryBreakBlock` | `net.minecraft.server.network.ServerPlayerInteractionManager` | **Multiplayer/servidor dedicado exclusivamente** — não existe em singleplayer no Beta 1.7.3 | Após remoção+tier+drop+pacote de resposta já resolvidos | Não necessário | Sim, com Mixin próprio (ver Correção 4) | Não (ver Correção 4) | Baixo–Médio (mesmo padrão: StationAPI já injeta em `@At("RETURN")` do mesmo método) | `PROVEN` (lido em código) | **Preferencial para multiplayer/servidor dedicado** |
| 5 | Mixin em `MultiplayerInteractionManager` (client) | `net.minecraft.client.MultiplayerInteractionManager` | Client multiplayer, mas **não autoritativo** — não resolve a quebra localmente | Antes de qualquer confirmação do servidor | — | Não (servidor não confirmou ainda) | — | — | `PROVEN` (StationAPI só mixa `getHardness` aqui, não a resolução) | Rejeitado como fonte de verdade; útil apenas para UX de predição futura, fora de escopo |
| 6 | Mixin em `ServerPlayNetworkHandler.handlePlayerAction` | `net.minecraft.server.network.ServerPlayNetworkHandler` | Multiplayer/servidor dedicado | Recepção do pacote, antes do processamento completo | Sim | Não confirmado neste ponto | — | Médio | `PROVEN` que existe; `INCONCLUSIVE` sobre estado do bloco neste ponto | Fallback secundário (mantido da pesquisa original) |
| 7 | `@Redirect`/`@Inject` em `Block.afterBreak` | `net.minecraft.block.Block` | Ambos os lados (é chamado nos dois fluxos) | Durante a quebra, antes/durante o drop | — | Sim | — | **Alto** — StationAPI já redireciona este exato call site em ambos os fluxos | `PROVEN` | Rejeitado (mantido) |
| 8 | `@Overwrite` | — | — | — | — | — | — | — | — | Rejeitado por política (mantido) |

**Nenhum candidato único cobre singleplayer e multiplayer/servidor dedicado
ao mesmo tempo.** Dois adaptadores são necessários — ver Correção 5.

## Correção 4 — revisão detalhada dos candidatos 3 e 4 (`@Inject(RETURN)`)

Para ambos os métodos (`SingleplayerInteractionManager.breakBlock` e
`ServerPlayerInteractionManager.tryBreakBlock`):

- **Verificar retorno de sucesso**: ambos retornam `boolean`. O Mixin do
  Harvester deve usar `@Inject(method = "...", at = @At("RETURN"))` com
  `CallbackInfoReturnable<Boolean>` e checar `cir.getReturnValue()` antes de
  agir — replica exatamente a checagem `flag && flag1` do hook legado, mas
  usando o valor de retorno do método atual em vez de duas variáveis
  separadas.
- **Capturar bloco e metadata antes da remoção**: `x, y, z` já são
  **parâmetros do método** em ambos os casos (`breakBlock(x,y,z,distance)`,
  `tryBreakBlock(x,y,z)`) — disponíveis em qualquer ponto de injeção sem
  necessidade de capturar estado externo. O Harvester deve fazer sua
  **própria** injeção `@Inject(at = @At("HEAD"))` (ou um ponto equivalente
  antes da remoção) para ler `world.getBlockId(x,y,z)`/
  `world.getBlockMetadata(x,y,z)` e guardar em um campo `@Unique` **próprio**
  — nunca reutilizando `stationapi_breakBlock_state`/
  `stationapi_tryBreakBlock_state` (campos `@Unique private` internos da
  StationAPI, inacessíveis e fora de contrato).
- **Não depender de campos privados da StationAPI**: confirmado possível —
  como `x,y,z` são parâmetros do método e o mundo é acessível via
  `Shadow`/campo já público/protegido conforme o lado, o Harvester não precisa
  ler nenhum campo interno da StationAPI para saber o que foi quebrado.
- **Ordenação com o Mixin existente da StationAPI**: em ambos os métodos, a
  StationAPI já tem um `@Inject(at = @At("RETURN"))` próprio
  (`stationapi_clearCache`) no mesmo ponto. Como o Harvester usaria seu
  próprio campo `@Unique` (não o da StationAPI) e apenas observaria
  `cir.getReturnValue()` sem modificá-lo, **não há dependência real de ordem
  de execução entre os dois injects** — cada um lê/escreve seu próprio
  estado. O risco não é de corretude, e sim de superfície geral (múltiplos
  Mixins no mesmo método aumentam a chance de um conflito futuro se a
  StationAPI mudar esse método); nenhuma prioridade de Mixin especial
  parece necessária, mas isso deve ser confirmado no experimento mínimo.

## Correção 5 — arquitetura de dois adaptadores + serviço de domínio comum

Proposta (não implementada nesta sessão):

```
                    ┌─────────────────────────────┐
                    │   Harvester core (domínio)    │
                    │  BlockBreakObserved(world,     │
                    │  player, pos, blockId, meta,    │
                    │  side, activationHeld)          │
                    │        → serviço comum          │
                    └───────────────┬─────────────────┘
                                    │
              ┌─────────────────────┴─────────────────────┐
              │                                             │
   ┌──────────▼───────────┐                    ┌────────────▼────────────┐
   │ Adaptador Singleplayer │                    │ Adaptador Multiplayer/   │
   │ (Mixin client-only)    │                    │ Servidor dedicado        │
   │                         │                    │ (Mixin server-only)      │
   │ @Inject RETURN em       │                    │ @Inject RETURN em        │
   │ SingleplayerInteraction-│                    │ ServerPlayerInteraction- │
   │ Manager.breakBlock      │                    │ Manager.tryBreakBlock    │
   └─────────────────────────┘                    └───────────────────────────┘
```

- **Serviço de domínio comum**: recebe um evento de domínio próprio do
  Harvester (não da StationAPI) contendo mundo, jogador, posição, bloco/meta
  pré-remoção, lado (`SINGLEPLAYER` ou `SERVER`), e o estado de ativação já
  resolvido (ver abaixo). Nenhuma lógica de "onde estou rodando" vaza para o
  serviço — cada adaptador já normaliza isso antes de chamar.
- **Adaptador singleplayer**: Mixin client-only em
  `SingleplayerInteractionManager`. Roda inteiramente no cliente; o estado de
  ativação (tecla V) é lido **diretamente** (não há servidor separado para
  informar).
- **Adaptador multiplayer/servidor dedicado**: Mixin server-only em
  `ServerPlayerInteractionManager`. Roda no servidor (integrado só existe a
  partir da 1.3.1 — aqui é sempre um processo servidor real, dedicado ou não).
  O estado de ativação **não pode** ser lido diretamente (é estado do
  cliente) — precisa chegar via rede (ver abaixo).
- **Separação client/common/server**: já exigida por
  `docs/ARCHITECTURE.md` ("Client classes must never be linked from
  common/server code"). Os dois adaptadores residem em pacotes distintos
  (`.../mixin/client/...`, `.../mixin/server/...`), e o serviço de domínio
  comum fica em `.../core/`, sem depender de nenhuma classe de Mixin ou de
  Minecraft diretamente (assinatura do serviço usa apenas tipos primitivos e
  tipos de domínio próprios do Harvester).

### Comunicação do estado hold-to-activate (tecla V) para o servidor

O servidor não pode ler o teclado do cliente. Peça de infraestrutura já
disponível na StationAPI, adequada a este problema
(`station-networking-v0/.../api/network/packet/PacketHelper.java`, lida
diretamente nesta revisão):

> `PacketHelper.send(Packet)`: "On client, sends the packet to the server if
> the current game is multiplayer, or handles the packet locally if the
> current game is singleplayer. On server, handles the packet locally."

Esse método já resolve exatamente a dualidade singleplayer/multiplayer no
nível de transporte — é o mesmo padrão que a própria StationAPI usa
internamente. Desenho proposto (não implementado):

1. Um pacote próprio do Harvester (`HarvesterActivationStateC2SPacket` ou
   nome equivalente a decidir), registrado via `PacketType.builder(...)`
   (framework já qualificado em `station-networking-v0`), carregando apenas
   um booleano (tecla pressionada/solta) e, opcionalmente, um carimbo de
   tempo/sequência para evitar reordenação.
2. O cliente observa a tecla V localmente (`Keyboard.isKeyDown`, como no
   legado) e, **em qualquer mudança de estado** (não a cada tick — reduz
   tráfego), chama `PacketHelper.send(new HarvesterActivationStateC2SPacket(held))`.
3. Em singleplayer, isso é resolvido localmente pelo próprio
   `PacketHelper` (sem round-trip de rede real) — o adaptador singleplayer
   nem precisa desse pacote, pode ler a tecla diretamente; o pacote existe
   principalmente para o caminho multiplayer.
4. No servidor (dedicado ou não), o handler do pacote **valida** antes de
   aceitar: jogador remetente corresponde à conexão (nunca confiar em um ID
   de jogador arbitrário no payload), limite de taxa de mudanças de estado
   (evitar flood), e o estado fica associado ao `ServerPlayerEntity`
   (nunca a uma variável global) — conforme `docs/MODDING_STANDARDS.md`
   seção 6 e `docs/SECURITY_POLICY.md` seção 8 (rede: "nenhuma confiança em
   cliente", "rate limiting").
5. O adaptador server-side (`ServerPlayerInteractionManager` Mixin) consulta
   esse estado associado ao jogador (não o teclado, que não existe no
   servidor) ao decidir se invoca o serviço de domínio comum.

Este desenho é uma proposta arquitetural para revisão humana — nenhum código
foi escrito nesta sessão.

## Correção 6 — dois experimentos mínimos independentes (substituem o único experimento da pesquisa original)

**Experimento A — Singleplayer**:
- Mixin client-only, `@Inject(RETURN)` em
  `SingleplayerInteractionManager.breakBlock`.
- Observa uma quebra local e loga exatamente uma vez (jogador, posição,
  bloco/meta capturados na própria injeção HEAD do Harvester).
- Não quebra blocos adicionais, não altera drops, não altera durabilidade,
  não adiciona keybinding, não implementa cadeia.

**Experimento B — Multiplayer**:
- Mixin server-only, `@Inject(RETURN)` em
  `ServerPlayerInteractionManager.tryBreakBlock`.
- Observa uma quebra processada pelo servidor (cliente remoto conectado) e
  loga exatamente uma vez no console do servidor.
- Mesmas restrições do Experimento A. **Não inclui ainda** o pacote de
  estado de ativação — este experimento observa qualquer quebra bem-sucedida,
  independentemente do estado da tecla, já que a tecla ainda não existe nesta
  fase.

Critério de sucesso: cada log aparece exatamente uma vez por bloco quebrado
no contexto correspondente, sem exceção, sem efeito colateral no
comportamento vanilla, e sem que o Experimento A dispare em contexto
multiplayer nem o Experimento B dispare em singleplayer (confirmando que os
dois Mixins realmente cobrem contextos disjuntos, não sobrepostos).

## Reclassificação de questões de paridade já provadas pelo legado

Aplicada em `OPEN_QUESTIONS.md` (ver esse arquivo para o texto completo
atualizado):

- **`Q0002`** (limite inclui o bloco original): **`PROVEN`** pelo código
  legado (`int broken = 1`). A questão de design (seguir ou divergir
  deliberadamente) permanece nominalmente aberta, mas o padrão é seguir o
  legado salvo decisão explícita em contrário.
- **`Q0003`** (espécies diferentes de tronco encadeiam juntas):
  **`PROVEN`**, confirmado por leitura direta de `HarvesterGroup.contains(int id)`
  (filtro por block ID apenas, sem checagem de metadata). A decisão de
  design sobre granularidade via `BlockState` no 2.x permanece aberta.
- **`Q0007`** (Unbreaking): **`NOT_APPLICABLE`** — Beta 1.7.3 não possui
  sistema de encantamentos. Questão considerada resolvida, não apenas
  `STRONG_INFERENCE` como antes.

## Conclusões desta revisão

- **`REFUTED`**: a premissa de que `ServerPlayerInteractionManager.tryBreakBlock`
  cobre singleplayer e multiplayer/servidor dedicado com o mesmo ponto de
  injeção.
- **`PROVEN`**: `SingleplayerInteractionManager.breakBlock` é o ponto de
  convergência real para singleplayer, por leitura direta de código-fonte
  (não apenas inferência de nome/papel).
- **`PROVEN`**: nenhum candidato único cobre os dois contextos; dois
  adaptadores de Mixin (client-only e server-only) chamando um serviço de
  domínio comum são necessários.
- **`PROVEN`**: `PacketHelper.send(Packet)` da StationAPI já resolve a
  dualidade singleplayer/multiplayer no nível de transporte, e é a peça
  recomendada para o canal de estado de ativação.
- **`PROVEN`**: `Q0002` e `Q0003` (fatos de comportamento legado); **`NOT_APPLICABLE`**
  para `Q0007`.
- **Nenhuma implementação de Mixin ou gameplay foi realizada nesta revisão.**

## Próxima ação exata

ADR 0002 revisada e apresentada para aprovação humana (ver
`better-beta-program/docs/decisions/0002-block-break-hook-selection.md`).
Nenhum código deve ser escrito antes dessa aprovação.
