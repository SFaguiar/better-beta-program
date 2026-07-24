# ADR 0004: optional multiplayer activation protocol (tranche 2)

- Status: **Accepted**
- Date: 2026-07-21
- Decided by: Samuel Aguiar (repository owner), confirmed directly across
  tranche 1 and tranche 2 scope approvals; this ADR records the protocol
  and lifecycle decisions already implemented and validated, it does not
  propose them for further deliberation.

## Context

Tranche 1 (`CLM-0025`, ADR-adjacent, recorded in `CURRENT_STATE.md`)
implemented the server-first `harvester:support` handshake: discovery,
timeout, and the `SUPPORT_UNKNOWN`/`SUPPORT_UNAVAILABLE`/
`SUPPORT_AVAILABLE_DISABLED` states, with no client-to-server (`C2S`)
packet and no per-player server state. Tranche 2 adds the activation
signal itself (`harvester:active`, `C2S`), the client-side opt-in and
`SUPPORT_AVAILABLE_ENABLED` state, per-player server-side state with a
rate limiter, deterministic lifecycle cleanup, and a purely observational
server-side break hook — all without introducing any multiplayer
gameplay effect. This ADR consolidates the protocol- and
lifecycle-level decisions this tranche makes, now that the observer hook
has been validated in real runtime (`EXP-0011`).

This is a distinct gate from ADR 0002 (block-break hook mechanism, still
`Proposed`): ADR 0002 decides which method a future multiplayer
chain-break would inject into and how; this ADR decides the activation
protocol, server authority, and lifecycle rules around the *signal* that
such a future chain-break would gate on. Accepting this ADR does not
accept ADR 0002.

## Decision

- **Multiplayer support is optional.** The same JAR operates as
  client-only, server-only, or both, depending on which side StationAPI's
  `stationapi:event_bus_client`/`stationapi:event_bus_server` entrypoints
  activate for. No separate build artifact exists for multiplayer.
- **The server is the sole authority.** Every value the server tracks per
  player (`supportAnnounced`, `active`, the rate-limit window) is written
  only by server-side code, in response to either its own lifecycle hooks
  or a client packet it has independently validated; the client never
  dictates outcome.
- **The client sends only a single boolean active state.** `harvester:active`
  carries exactly one boolean (`active`) and nothing else.
  `HarvesterActivePayload.parse` rejects, outright and without partial
  application, any message carrying an additional field of any type.
- **The client never sends coordinates, a BFS plan, material, tool, drops,
  or results.** No such field exists in the protocol, and none is planned
  for this activation signal — a future chain-break gameplay tranche
  would introduce its own, separately reviewed, server-computed outcome
  reporting, not client-supplied gameplay data.
- **Support is announced by the server.** `harvester:support`
  (tranche 1, unchanged wire format) is the only server-initiated
  message; the client never requests it and never sends anything before
  receiving it.
- **Activation requires both a local per-endpoint opt-in and server
  permission.** `SUPPORT_AVAILABLE_ENABLED` (the only state from which a
  key press sends `harvester:active`) is reached only when the server's
  live `multiplayerAllowed` is `true` **and** the player's own
  per-server `multiplayerOptIn` file (client-only,
  `config/harvester/servers/<host>-<hash>.properties`) is `true`. Either
  condition alone yields `SUPPORT_AVAILABLE_DISABLED`.
- **The safe default is `multiplayerAllowed=false`.** Unchanged from
  tranche 1: a server operator must explicitly opt in before any client
  can ever reach `SUPPORT_AVAILABLE_ENABLED` on that server, regardless
  of the client's own opt-in file.
- **The protocol v1 rate limit is fixed at 4 real transitions/second/player.**
  Not configurable in this tranche (`HarvesterRateLimiter`, a sliding
  1-second window, 4-slot ring buffer) — a decision already `DECIDED` in
  tranche 1's own design record and not revisited here. A duplicate value
  is idempotent and never consumes a slot; a genuine change beyond the
  limit is rejected and forces `active=false`.
- **State is transitory and tied to the player's instance identity.**
  `HarvesterMultiplayerServerRegistry`, a thin specialization of
  `HarvesterIdentityRegistry<K, V>` (`IdentityHashMap`, never a name or a
  UUID — this Minecraft version has neither on a player/entity class),
  holds one `HarvesterMultiplayerPlayerState` per connected
  `ServerPlayerEntity` instance, in memory only, never persisted to disk.
- **Lifecycle cleanup is deterministic, not GC-dependent.** Four
  explicit, disassembly-confirmed Mixin hooks cover every event that must
  clear or reset state: `ServerPlayNetworkHandlerDisconnectMixin`
  (common client disconnect), `ServerPlayerEntityDisconnectMixin`
  (server-initiated kick), `PlayerManagerLifecycleMixin` (respawn — a new
  instance, old entry removed; and dimension change — the same instance,
  operational state reset in place while `supportAnnounced` is
  preserved), and `MinecraftServerShutdownMixin` (full registry
  teardown). None relies on garbage collection or a `WeakHashMap`.
- **The observer hook was validated before any multiplayer chain-break
  implementation.** `ServerPlayerInteractionManagerObserverMixin` on
  `ServerPlayerInteractionManager.tryBreakBlock(III)Z` is strictly
  observational this tranche: it never cancels the method, never alters
  its return value, never runs BFS, never breaks an additional block,
  and never touches drops, durability, range, protection, or
  permissions. With `diagnosticLogging=false` it does not even perform
  the cheap post-state read; with `true` it emits one
  `[HARVEST-MP-OBSERVE]` line per break. This validates the hook point
  itself for a *future* gameplay tranche without committing to using it
  for anything beyond observation today.
- **No additional multiplayer block break exists yet.** This tranche
  introduces no gameplay effect of any kind server-side; `active` and the
  observer log are diagnostic groundwork only.

## Compatibility

Four client/server pairings, consolidated from `CLM-0025`–`CLM-0028` and
`ARCHITECTURE.md`'s compatibility matrix:

- **Harvester + StationAPI client → vanilla server**: compatible;
  multiplayer support is structurally inactive (no `harvester:support` is
  ever received, discovery times out to `SUPPORT_UNAVAILABLE`, no
  `harvester:active` is ever sent).
- **Client without StationAPI → StationAPI server**: incompatible, by a
  structural StationAPI protocol behavior (`CLM-0026`) — the server's
  `ServerRegistrySynchronizer` sends a registry-sync packet
  unconditionally to any peer, and a client without StationAPI rejects
  the unknown packet ID before login completes. This is a StationAPI
  dependency behavior, outside the Harvester's scope to fix.
- **StationAPI-only client (no Harvester) → StationAPI + Harvester
  server**: compatible, vanilla-equivalent behavior (`CLM-0027`) —
  `isModded()` only proves StationAPI presence, so the server still sends
  `harvester:support`, which the unmodified client's
  `MessageListenerRegistry` silently discards (no listener registered);
  no `Bad packet id` and no Harvester-caused disconnect.
- **Both sides with Harvester**: discovery and activation available per
  server/client configuration, exactly as this ADR's decisions specify.

## Evidence

Recorded without inflating conclusions; see `CLM-0028`, `CLM-0029`
(dimension change specifically, recorded as its own claim to keep one
epistemic status per claim), and `EXP-0011` for the full record.

- 194 automated tests (`clean test classes`, pinned JDK 17), 0 failures,
  0 errors — `PROVEN_WITHIN_SCOPE` for the pure logic (payload, rate
  limiter, per-player state, identity registry, key-transition tracker,
  opt-in file loader).
- T1–T6 real runtime (dedicated server, `online-mode=false`), conducted
  in the implementation session and reviewed retrospectively this
  session (`EXP-0011`) — not re-executed this session.
- The common-disconnect hook fix (`ServerPlayNetworkHandlerDisconnectMixin`,
  added after T6 revealed `ServerPlayerEntity.onDisconnect()` never fires
  for a normal client disconnect) — `PROVEN_WITHIN_SCOPE`.
- The observer hook produces no behavior change — `PROVEN_WITHIN_SCOPE`
  (T5, plus static inspection confirming no cancellation, no BFS, no
  additional break, no world mutation).
- Lifecycle cleanup by logout, kick, respawn, dimension change, and
  shutdown — `PROVEN_WITHIN_SCOPE` for logout/kick/shutdown (T6 plus unit
  tests); `STRONG_INFERENCE` for dimension change specifically (unit test
  plus hook inspection, not direct manual runtime).
- T4's original session report did not fulfil the literal test script —
  reconciling the logs afterward showed one connection carrying a
  confused operator sequence, not a clean single press/hold/release.
  This is recorded as a documented correction, not a hidden gap.
- The subsequent, isolated revalidation of T4 ran two independent
  press-hold-release cycles in one connection; each cycle individually
  produced: 1 `true` accepted, 1 `false` accepted, 0 duplicates, 0
  rejections, 0 warnings.
- Dimension change is covered by unit test
  (`HarvesterMultiplayerPlayerStateTest`'s `resetOnWorldChange_*`
  scenarios) plus disassembly-based inspection of
  `PlayerManagerLifecycleMixin#harvester$onDimensionChange`, not by
  direct manual runtime — recorded as `STRONG_INFERENCE`, not
  `PROVEN_WITHIN_SCOPE`, specifically for this one aspect.

## Consequences

- A future gameplay tranche (server-authoritative chain break) can now
  build on a validated activation signal and a validated, inert observer
  hook, without re-litigating the protocol, opt-in, rate limit, or
  lifecycle rules this ADR fixes.
- ADR 0002 (hook mechanism) remains `Proposed` — this ADR's acceptance of
  the *observer* use of `tryBreakBlock` does not accept that method for
  *active* gameplay use (cancellation, BFS, additional breaks). A
  separate ADR update or new ADR is required before that.
- The fixed 4/second rate limit and the absence of a re-announce protocol
  for `harvester:support` are accepted constraints of protocol v1; either
  would require a new decision (and likely a protocol version bump) to
  change.
- Dimension-change lifecycle correctness rests on `STRONG_INFERENCE`, not
  `PROVEN_WITHIN_SCOPE` — a future session should close this gap with a
  direct runtime observation before treating it as fully proven.

## Related records

- `docs/decisions/0002-block-break-hook-selection.md` (hook mechanism,
  unaffected — remains `Proposed`).
- `docs/knowledge/claims/CLM-0025.md`, `CLM-0026.md`, `CLM-0027.md`
  (tranche 1 and compatibility matrix, unaffected).
- `docs/knowledge/claims/CLM-0028.md`, `CLM-0029.md` (new, this
  tranche).
- `docs/knowledge/experiments/EXP-0009.md`, `EXP-0011.md` (new, this
  tranche).
- `minecraft-b1.7.3-harvester/docs/ARCHITECTURE.md`, "Optional
  multiplayer, tranche 2" section.
- `docs/operations/CURRENT_STATE.md`, `NEXT_ACTIONS.md`.

## Historical note

This ADR does not reopen tranche 1's own decisions (server-first
announcement, no re-announce protocol, `multiplayerAllowed=false`
default, fixed 4/s rate limit) — those were already `DECIDED` before this
tranche began and are restated here only for a single, consolidated
protocol record. It records tranche 2 as implemented and validated, not
as a proposal.
