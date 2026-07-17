# ADR 0002: block-break hook selection (Stage 0)

- Status: **Proposed (Revision 2)** — awaiting human approval; no implementation exists yet; **blocked pending the additional source review described below**.
- Date: 2026-07-16 (revised 2026-07-16)

## Blocking note (technical reference corpus task, 2026-07-16)

This ADR is not being revised in this pass. A technical reference corpus was
acquired and fixed to the project's exact pinned versions (StationAPI,
Fabric Loader, Sponge Mixin, MixinExtras, Babric Loom extension, Biny
mappings — see
`better-beta-program/docs/sources/TECHNICAL_REFERENCE_INDEX.md`), correcting
two checkouts that were previously on the wrong ref (StationAPI was on
`develop` instead of the pinned tag; the Babric Loom extension was on the
wrong branch for the pinned plugin version). Several of this ADR's
supporting claims were originally read against those wrong-ref checkouts and
should be revalidated against the now-correctly-pinned sources before this
ADR is approved. See
`better-beta-program/docs/research/ADR_0002_SOURCE_READINESS.md` for the
full gap list and readiness assessment (`PARTIALLY_READY`). This ADR remains
`Proposed` until that review happens and is approved separately — no Mixin
implementation may proceed before then.

## Revision note

**Revision 2 corrects a wrong architectural premise from Revision 1.**
Revision 1 treated `ServerPlayerInteractionManager.tryBreakBlock` as a single
point covering both singleplayer and dedicated-server play, on the assumption
that singleplayer runs an integrated server. **That assumption is wrong**:
Minecraft Java Edition Beta 1.7.3 has no integrated server in singleplayer —
that architecture was introduced in Java Edition 1.3.1. This revision
replaces the single-hook decision with a two-adapter architecture. Full
detail: `better-beta-program/docs/worklog/2026-07-16-block-break-hook-research-revision.md`
(supersedes the singleplayer-coverage claim in the original research worklog,
`2026-07-16-block-break-hook-research.md`, without rewriting that historical
record).

## Context

`minecraft-b1.7.3-harvester/docs/HOOKS.md` marks "Block-break observation" as
"Research pending," requiring evidence of correct side, cancellation
semantics, tool/block state access, and multiplayer authority before any
Mixin is written. `AGENTS.md` mandates a fixed preference order — StationAPI
public API → event → callback/stable extension → access widener → minimal
Mixin — and bans `@Overwrite` without a separately approved ADR.

Full research is recorded in
`better-beta-program/docs/worklog/2026-07-16-block-break-hook-research.md`
(original) and
`better-beta-program/docs/worklog/2026-07-16-block-break-hook-research-revision.md`
(correction — read this one for the current, accurate picture). This ADR
summarizes only the decision itself.

Key findings:
- StationAPI does not expose any public API/event sufficient to observe an
  arbitrary block break (vanilla or third-party block/tool). The closest
  existing surfaces — `BlockEvent.BeforeDrop` (fires during drop calculation,
  too late/narrow) and `Item.preMine` (a per-item cancel hook, not an
  observer) — do not satisfy the requirement.
- Beta 1.7.3 has **two structurally different break-resolution flows**, not
  one:
  - **Singleplayer**: resolved entirely client-side, in one method —
    `net.minecraft.client.SingleplayerInteractionManager.breakBlock(int, int, int, int): boolean`
    (`PROVEN` by reading `SingleplayerInteractionManagerMixin.java`: this
    single method caches the pre-removal `BlockState`, redirects the tier
    check, redirects `Block.afterBreak` for drops, and clears its cache at
    `RETURN` — no network packet involved). This is the direct functional
    analog of the legacy `PlayerControllerSP.sendBlockRemoved`, confirmed by
    code, not by name/role inference.
  - **Multiplayer / dedicated server**: the client
    (`MultiplayerInteractionManager`) only redirects the hardness/mining-speed
    calculation — it never resolves the break locally (`PROVEN` by the
    absence of a `canHarvest`/`afterBreak` redirect in
    `MultiplayerInteractionManagerMixin.java`). The client sends a
    `PlayerActionC2SPacket`; the server's
    `ServerPlayNetworkHandler.handlePlayerAction` dispatches to
    `ServerPlayerInteractionManager.onBlockBreakingAction`/`tryBreakBlock`,
    which resolves the break the same way `SingleplayerInteractionManager`
    does (cache state, tier redirect, `afterBreak` redirect, clear cache at
    `RETURN`) and sends a `BlockUpdateS2CPacket`/`FlattenedBlockChangeS2CPacket`
    back to observing clients.
  - **No single class or method exists in both flows.** A one-Mixin design is
    not possible.
- Every plausible Mixin target on both flows already has at least one
  StationAPI Mixin attached (`station-flattening-v0`, `station-items-v0`), a
  concrete conflict-risk signal, not a hypothetical one. Both `RETURN`
  injection points of interest (`SingleplayerInteractionManager.breakBlock`
  and `ServerPlayerInteractionManager.tryBreakBlock`) already carry a
  StationAPI `@Inject(at = @At("RETURN"))` (`stationapi_clearCache`) — this is
  low correctness risk (Harvester would read its own `@Unique` state and the
  method's own return value, never StationAPI's private cache field), but
  adds to the general fragility of stacking Mixins on the same method.
- The legacy Harvester 1.x hook
  (`PlayerControllerSP.sendBlockRemoved`, client-only, singleplayer-only —
  used here strictly as behavioral prose reference per
  `LEGACY_CONTAINMENT.md`, never as source) never had to solve multiplayer
  authority or a client-only key-state signal reaching the server. Both are
  new problems for 2.x, addressed below.

## Decision

Adopt **two independent minimal Mixin adapters**, each covering exactly one
flow, both calling into a single shared domain service — since no sufficient
public API/event exists for either flow (satisfying the "impossibility" bar
the preference order requires before falling back to Mixin), and since no
single Mixin target can cover both flows in Beta 1.7.3.

### Adapter 1 — Singleplayer (client-only Mixin)

- **Target**: `@Inject` at `RETURN` of
  `net.minecraft.client.SingleplayerInteractionManager.breakBlock(int x, int y, int z, int distance): boolean`.
- **Scope**: singleplayer only. Never loaded on a dedicated server (client
  package; `docs/ARCHITECTURE.md` already forbids linking client classes from
  common/server code).
- Captures block id/meta itself via a Harvester-owned `@Inject(at = @At("HEAD"))`
  (or equivalent pre-removal point) reading `world.getBlockId(x,y,z)`/
  `world.getBlockMetadata(x,y,z)` into a Harvester `@Unique` field — never
  reads StationAPI's own `@Unique` cache fields.
- Reads the activation key (V) directly — no network involved, singleplayer
  has no server to ask.

### Adapter 2 — Multiplayer / dedicated server (server-only Mixin)

- **Target**: `@Inject` at `RETURN` of
  `net.minecraft.server.network.ServerPlayerInteractionManager.tryBreakBlock(int x, int y, int z): boolean`.
- **Scope**: multiplayer and dedicated server only. Never the singleplayer
  path (that class is never instantiated there in Beta 1.7.3).
- Same capture pattern as Adapter 1, independently implemented server-side.
- Reads the player's activation-key state from server-held per-player state,
  **populated by a Harvester network packet** (see below) — the server can
  never read the client's keyboard directly.

### Shared domain service

Both adapters call one common service (in `.../core/`, per
`docs/ARCHITECTURE.md`'s existing separation) with a Harvester-owned event
type carrying: world, player, position, pre-removal block id/meta, side
(`SINGLEPLAYER` or `SERVER`), and the already-resolved activation state. The
service contains no Mixin-specific or Minecraft-specific types in its
signature.

### Activation-key network signal (multiplayer only)

The server cannot read the client's keyboard. Proposed channel, built on
`station-networking-v0`'s existing `PacketHelper.send(Packet)` — which
already resolves the singleplayer/multiplayer duality at the transport layer
("on client, sends to the server if multiplayer, or handles locally if
singleplayer; on server, handles locally"):

1. A Harvester-owned packet (e.g. `HarvesterActivationStateC2SPacket`),
   registered via the existing `PacketType.builder(...)` framework, carrying
   a boolean (key held/released).
2. The client sends it only on state *change* (not every tick), via
   `PacketHelper.send(...)`.
3. The server validates the sender matches the connection (never trusts a
   player ID in the payload), rate-limits state changes, and stores the
   state keyed to the `ServerPlayerEntity` — never in a global/static field
   — per `docs/MODDING_STANDARDS.md` section 6 and `docs/SECURITY_POLICY.md`
   section 8.
4. Adapter 2 reads this per-player state when deciding whether to invoke the
   shared domain service.

This channel is architecture only in this ADR — no packet class, handler, or
registration is implemented yet.

### Explicitly rejected

- A single Mixin covering both flows — impossible in Beta 1.7.3 (no
  integrated server).
- Any Mixin on `MultiplayerInteractionManager` as a source of truth — it is
  not authoritative (the server hasn't confirmed the break yet); usable only
  for a future client-side visual-prediction feature, out of scope here.
- `@Redirect`/`@Inject` on `Block.afterBreak` — StationAPI already redirects
  this exact call site in **both** flows; confirmed conflict, not
  hypothetical.
- `@Overwrite` — banned by policy; no candidate has been shown impossible.

### Fallback targets

- If empirical validation during the minimal experiments shows
  `tryBreakBlock` is not the correct server-side point, fall back to
  `finishMining` on the same class.
- If both server-side targets prove unsuitable, fall back to `@Inject` on
  `ServerPlayNetworkHandler.handlePlayerAction` — correct side, but earlier
  and more generic (also covers block interaction, not just breaking).
- No fallback is proposed for the singleplayer adapter — `breakBlock` is the
  only method resolving the break in that flow.

This decision governs Stage 0 selection only. It does not authorize
implementation — **two separate minimal experiments** (one per adapter, see
the revision worklog) must run and be reviewed before any further Harvester
Mixin work proceeds.

## Consequences

- `minecraft-b1.7.3-harvester/src/main/resources/harvester.mixins.json`
  will need **two** Mixin registrations once this ADR is approved (one
  client-side, one server-side) — until then it remains empty by design.
- Future Harvester Mixins must be tested for ordering/priority conflicts
  against StationAPI's existing `stationapi_clearCache` injects on both
  target methods — analysis in the revision worklog finds this low-risk for
  correctness (independent state, no shared field access) but not
  risk-free (general fragility of multi-Mixin methods across StationAPI
  version changes).
- The shared domain service must be designed so neither adapter needs to
  know about the other's existence or transport mechanism — the service
  boundary is the only place "singleplayer vs. multiplayer" logic should
  ever need to be reconciled again.
- The activation-key network packet is new infrastructure with no legacy
  precedent (`OPEN_QUESTIONS.md` `Q0008`) — its exact validation/rate-limit
  parameters remain to be designed at implementation time, not in this ADR.
- If a future StationAPI release adds a public block-break event for either
  flow, this decision should be revisited and the corresponding Mixin
  superseded per the mandatory preference order.
