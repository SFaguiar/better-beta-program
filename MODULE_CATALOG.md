# Module catalog

The canonical product source is `_inputs/Lista de Mods Minecraft b1.7.3.md`. This catalog makes it operational without replacing its detailed feature and exclusion lists. If wording here appears narrower, the canonical input wins until an ADR explicitly changes scope. Source order is retained as `S`; roadmap position as `R`.

Classification is a product profile: Preservation modules may belong to the standard profile; QoL modules are optional; Backports are independent opt-ins. Complexity is preliminary (`L`, `M`, `H`, `VH`). Save impact means the module may write or materially transform world/player state and therefore needs removal/migration evidence.

## Preservation

| Module | Purpose and retained feature scope | Explicit non-goals | Risk; side; save; complexity | Conceptual dependencies; order |
| --- | --- | --- | --- | --- |
| Beta Stability Fixes | Evidence-driven crash, corrupt-save, invalid chunk/entity, resource-leak, freeze, asset-fallback, recovery, and diagnostic fixes | Modern world conversion, DataVersion, engine rewrite | Semantic drift/data loss; both; yes; VH | Save/engine evidence; S1, R39 |
| Safe World | Incremental verified backups, rotation, pre-change/pre-repair snapshots, copy-first restore, comparisons, selective recovery, disk/unclean-exit warnings | Silent overwrite of the only world copy; cloud platform | Data loss/space; both; yes; H | Atomic I/O and versioned manifests; S2, R19 |
| World Manager | Copy/export/import/test-copy, metadata/seed/config inspection, integrity, read-only mode, session-lock and mod-data awareness, local notes | Editing arbitrary NBT as a general-purpose editor | Save mutation/privacy; client/integrated; yes; H | Safe World contracts; S3, R20 |
| Classic Controls | Toggle/hold sneak, mouse and menu sensitivity controls, pick block, keybind conflict visibility, bounded control accessibility | Combat automation or movement cheats | Input conflicts; client; no; M | Shared keybind conventions only; S4, R7 |
| Classic Block Fixes | Reproduced block behavior, placement, update, collision, metadata, redstone, piston, fluid, and multiplayer corrections | Modern block semantics by default | Technical contraptions/save state; both; yes; VH | Regression fixtures; S11, R34 |
| Minimal HUD | Configurable coordinates/status visibility, restrained overlays, scale/opacity and clean screenshots | Minimap, enemy radar, gameplay automation | Visual conflicts; client; no; M | Rendering/keybind conventions; S13, R4 |
| Classic Interface Fixes | Beta-faithful GUI scaling, clipping, focus, keyboard/mouse behavior, inventories, tooltips, localization, and resolution fixes | Wholesale modern UI replacement | GUI/Mixin conflicts; client; no; H | Accessibility hooks; S14, R9 |
| Better Chat | History, scrolling, copy, timestamps/opacity/scale, safe links, commands and multiplayer chat usability | Social network, moderation backend, voice chat | Privacy/server protocol; client/both; no; H | Server capability detection; S16, R8 |
| Multiplayer Sync Fixes | Reproduced inventory, entity, block, animation, container, durability, and state synchronization defects | New protocol or speculative rewrites | Duplication/desync; both; yes; VH | Authoritative-server tests; S17, R35 |
| Classic Performance | Profiled memory, chunk, rendering, texture, entity, I/O, startup and server performance fixes | Unproven micro-optimizations or engine rewrite | Behavior/timing drift; both; no; VH | Profiling and regression suite; S19, R38 |
| Lighting Fixes | Reproduced block/sky lighting, relight, chunk edge, update, flicker and persistence corrections | Modern lighting engine/backport by default | Save/render changes; both; yes; VH | World fixtures; S20, R36 |
| Render Fixes | Reproduced culling, transparency, z-order, particles, entities, weather, FOV, fullscreen and resource lifecycle defects | Renderer replacement, Vulkan | GPU compatibility; client; no; VH | Visual baselines/profiling; S21, R37 |
| Classic Audio Mixer | Independent categories, device/reload behavior, attenuation/looping and safe volume controls while retaining classic soundscape | New sound content or voice chat | Audio backend conflicts; client; no; H | Resource lifecycle; S22, R10 |
| Sound Captions | Configurable directional captions for meaningful game sounds with spam control and accessibility options | Entity radar or hidden-information disclosure | Information advantage/performance; client; no; H | Audio event taxonomy; S23, R11 |
| Visual Accessibility | Color/contrast, flashing, particles, overlays, fonts and bounded visibility aids | X-ray, night vision, competitive information cheats | Fairness/render conflicts; client; no; H | Render/UI hooks; S24, R12 |
| Beta Debug Toolkit | Opt-in diagnostics for chunks/entities/ticks/memory/network, exportable sanitized reports and reproducible test evidence | Cheat-oriented inspector in normal profiles | Sensitive logs/performance; both; no; H | Logging/redaction standards; S32, R22 |

## Optional quality of life

| Module | Purpose and retained feature scope | Explicit non-goals | Risk; side; save; complexity | Conceptual dependencies; order |
| --- | --- | --- | --- | --- |
| Inventory Flow | Predictable quick movement, hotbar/restock and container transfer with explicit rules | Automatic storage network or item creation | Duplication/loss; both; player data; H | Transaction model; S5, R15 |
| Inventory Sorter | Deterministic configurable sorting preserving metadata, stack limits and selected slots | Item deletion/merging incompatible metadata | Duplication/loss; both; player/container; H | Transaction model; S6, R14 |
| Storage Helper | Search/highlight, deposit/withdraw matching, naming and local organization aids | Remote/global storage or logistics automation | Duplication/privacy; both; container; H | Inventory transaction core (not shared runtime); S7, R16 |
| Crafting Comfort | Recipe memory, controlled repeat/transfer, missing-item feedback and safe crafting ergonomics | Recipe unlock progression or autocrafting network | Duplication/recipe drift; both; player; H | Authoritative crafting validation; S8, R17 |
| Furnace Helper | Fuel/time/status visibility and safe input/output transfer aids | Faster smelting, free fuel, automation network | Duplication/tick semantics; both; block state; M | Container transaction tests; S9, R18 |
| Builder's Precision | Placement orientation/preview, reach-safe targeting and deliberate building controls | Printer, schematic autobuild, expanded reach | Multiplayer fairness/desync; both; world; H | Server validation; S10, R24 |
| Tool Care | Durability warnings, configurable thresholds, swap/stop safeguards and repair information | Free repair, durability removal, automated mining | Input surprise/fairness; both; player; M | Inventory/keybind rules; S12, R13 |
| Item Tooltip Plus | Metadata/durability/ID and contextual item details with configurable verbosity | Hidden server data or modern rarity/progression system | Compatibility/information clutter; client; no; M | Tooltip API; S15, R3 |
| Server List Plus | Safer saved-server management, status/history, sorting, notes and compatibility visibility | Account service, friends platform, server scraping | Address/privacy leakage; client; local config; M | Redacted storage; S18, R5 |
| Screenshot Tools | Timestamped naming, clean-HUD capture, metadata sidecar/options and screenshot feedback | Cloud upload or account integration | Personal data/path leakage; client; local files; M | Redaction policy; S25, R2 |
| Focus Pause | Configurable pause/mute/focus behavior distinguishing singleplayer and multiplayer | Pausing an authoritative remote server | Accidental unpause/input; client; no; L | Lifecycle events; S26, R1 |
| Classic Convenience | Carefully bounded toggles for friction reduction that preserve survival progression | Bundle of backports or mandatory global tweaks | Scope creep/conflicts; both; maybe; H | Each toggle independently tested; S27, R25 |
| Better Beta Profiles | Exportable/versioned groups of independent mod configuration with validation and safe fallback | Mandatory core, runtime dependency, account sync | Coupling/config corruption; both; local config; H | Optional discovery only; S28, R23 (broader Companion layer: see ADR 0003) |
| World Creation Plus | More explicit seed/options/presets, validation and reproducible creation summaries | Modern world generation or biome backport | Save compatibility; integrated/server; yes; H | World format evidence; S30, R21 |
| Labels & Display | Beta-suitable labels, signs/display readability and bounded presentation helpers | Modern entity/block suite copied wholesale | Persistent IDs/rendering; both; yes; H | Backport/removal rules if new content; S35, R26 |
| Builder Utilities | Measurement, counting, alignment and bounded planning aids | Automated placement, world edit, schematic printer | Fairness/performance; both; maybe; H | Server validation; S36, R28 |
| Death Recovery | Coordinates/history, recoverability guidance and configurable non-cheating recovery aids | Automatic teleport, keepInventory by stealth, item resurrection | Progression/privacy; both; player/world; H | Server authority and config; S38, R6 |

## Independent backports

| Module | Purpose and retained feature scope | Explicit non-goals | Risk; side; save; complexity | Conceptual dependencies; order |
| --- | --- | --- | --- | --- |
| Classic Creative Tools | A bounded creative workflow suitable for Beta, including inventory/search/build test utilities | Modern creative ecosystem copied wholesale into Preservation | Item/world mutation; both; yes; H | Stable IDs and server rules; S29, R30 |
| Open to LAN | Explicit temporary integrated-server exposure, permissions and clear session status | Account/friends infrastructure or unsafe automatic exposure | Network security; both; no; VH | Authentication/threat model; S31, R32 |
| Classic Resource Packs | Opt-in resource override/reload workflow compatible with classic assets and failure fallback | Redistributing Minecraft assets or modern pack semantics without adaptation | IP/memory/render; client; local config; H | Asset provenance; S33, R31 |
| Classic Storage Backports | Independently configurable later storage concepts adapted to Beta | Mandatory expanded storage or logistics automation | Persistent IDs/item loss; both; yes; VH | Removal/migration and recipes; S34, R27 |
| Classic Transport & Tethering | Independently configurable later transport/tether concepts adapted to Beta | Replacing Beta travel progression by default | Entity/world persistence; both; yes; VH | Networking and stable IDs; S37, R29 |
| Classic Server Rules | Explicit server-owner toggles for bounded later rule concepts and operational controls | Hidden client overrides or centralized service | Authority/compatibility; server/both; config/world; H | Capability/config protocol; S39, R33 |

## Program-wide exclusions retained from the source

The catalog excludes mechanics that redefine Beta survival, storage/automation that replaces its logistics, incompatible world-generation changes, disproportionate modern infrastructure, and advanced mapmaking systems. Examples may be researched, but inclusion requires a separate module proposal and ADR; it is never inferred from a similarly named modern feature.

## Catalog controls

- Detailed acceptance criteria will be copied into each future module repository only when that module starts.
- No code may be copied from an existing mod merely because behavior is similar.
- Every save-impact assumption is provisional until a design proves otherwise; uncertainty triggers the stricter gate.
- The 39 repositories do not yet exist and must not be bulk-created.
