# ADR 0002: block-break hook selection (Stage 0)

- Status: Proposed — awaiting human approval; no implementation exists yet.
- Date: 2026-07-16

## Context

`minecraft-b1.7.3-harvester/docs/HOOKS.md` marks "Block-break observation" as
"Research pending," requiring evidence of correct side, cancellation
semantics, tool/block state access, and multiplayer authority before any
Mixin is written. `AGENTS.md` mandates a fixed preference order — StationAPI
public API → event → callback/stable extension → access widener → minimal
Mixin — and bans `@Overwrite` without a separately approved ADR.

Full research (sources, flow reconstruction, candidate matrix, evidence
classification) is recorded in
`better-beta-program/docs/worklog/2026-07-16-block-break-hook-research.md`.
This ADR summarizes only the decision itself.

Key findings from that research:
- StationAPI does not expose any public API/event sufficient to observe an
  arbitrary block break (vanilla or third-party block/tool). The closest
  existing surfaces — `BlockEvent.BeforeDrop` (fires during drop calculation,
  too late/narrow) and `Item.preMine` (a per-item cancel hook, not an
  observer) — do not satisfy the requirement.
- Every plausible Mixin target on both the client and server side already
  has at least one StationAPI Mixin attached (`station-flattening-v0`,
  `station-items-v0`), a concrete conflict-risk signal, not a hypothetical
  one.
- Unlike the legacy Harvester 1.x hook (`PlayerControllerSP.sendBlockRemoved`,
  client-only, singleplayer-only — used here strictly as behavioral prose
  reference per `LEGACY_CONTAINMENT.md`, never as source), the currently
  mapped Beta 1.7.3 codebase exposes a real, distinct server-side class
  (`ServerPlayerInteractionManager`) that exists even in singleplayer, because
  singleplayer runs an integrated server. A single server-side Mixin can
  therefore plausibly cover both singleplayer and dedicated-server play,
  which the legacy architecture could not do.

## Decision

Adopt a minimal Mixin as the hook mechanism, since no sufficient public
API/event exists (satisfying the "impossibility" bar the preference order
requires before falling back to Mixin).

- **Preferred target**: `@Inject` at `RETURN` of
  `net.minecraft.server.network.ServerPlayerInteractionManager.tryBreakBlock(int, int, int)`,
  server side only. This point is reached after vanilla has already resolved
  block id/meta, the tool-tier check, durability application, and the drop
  call — mirroring the single-choke-point role the legacy hook played, but
  server-authoritative and shared between singleplayer (integrated server)
  and dedicated server.
- **Fallback target**: `finishMining` on the same class, if empirical
  validation during the minimal experiment (see worklog) shows
  `tryBreakBlock` is not the correct point for a single block's break
  resolution.
- **Secondary fallback**: `@Inject` on
  `ServerPlayNetworkHandler.handlePlayerAction`, only if both of the above
  prove unsuitable — accepted as correct-side but too early/generic (it also
  covers block interaction, not just breaking).
- **Explicitly rejected**: any Mixin on the client-side
  `SingleplayerInteractionManager`/`MultiplayerInteractionManager` (not
  authoritative — conflicts with the "server-authoritative wherever the
  architecture allows" requirement); any Mixin/redirect on `Block.afterBreak`
  (StationAPI already redirects the same call site — confirmed conflict, not
  just risk); `@Overwrite` (banned by policy; no candidate above has been
  shown impossible).

This decision governs Stage 0 selection only. It does not authorize
implementation — a separate minimal experiment (observe-and-log-once, no
chaining, no config, no keybinding, no drop/durability change) must run and
be reviewed before any further Harvester Mixin work proceeds.

## Consequences

- `minecraft-b1.7.3-harvester/src/main/resources/harvester.mixins.json`
  will stop being empty once this ADR is approved and the minimal experiment
  is authorized; until then it remains empty by design.
- Future Harvester Mixins on `ServerPlayerInteractionManager` must be tested
  for ordering/priority conflicts against `station-flattening-v0`'s existing
  Mixin on the same class (and, if the fallback target is used instead,
  against whichever StationAPI Mixins are later found on it).
- The exact local variables available at the injection point (pre-break
  block id/meta, tier-check result) are not yet confirmed — `STRONG_INFERENCE`
  from method role, not `PROVEN` from reading bytecode. The minimal experiment
  must confirm this before any chaining logic is designed around it.
- If a future StationAPI release adds a public block-break event, this
  decision should be revisited and the Mixin superseded per the mandatory
  preference order.
