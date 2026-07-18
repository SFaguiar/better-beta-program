# Better Beta roadmap

No later stage starts merely because code exists. Each stage requires its applicable gate and recorded automated and manual evidence.

## Stage 0 — Pilot project

1. Port Harvester to Babric + StationAPI.
2. Release stable Harvester 2.0.
3. Extract the proven methodology.
4. Create the mod template.

Harvester sequence: Gradle/Babric/StationAPI foundation; minimal entrypoints; configuration and keybindings; break-hook discovery and validation; testable chain-planning core; tree felling; vein mining; tools and tiers; durability; grouped drops; legacy configuration migration; singleplayer regression; authoritative multiplayer; release candidate; release 2.0.

This roadmap records those features but the environment increment implements none of them.

### Harvester gate

- Functional parity and configuration are complete.
- Client and dedicated server pass.
- CI passes and a clean installation is reproduced.
- The manual matrix is complete.
- Proprietary/prohibited files are absent.
- Documentation and a release candidate are ready.

## Stage 1 — Infrastructure

1. `better-beta-program`.
2. `better-beta-mod-template`.

The definitive template may be extracted only after Harvester compiles, runs client and server, uses Mixins correctly, has configuration, passes CI, completes a release candidate, and passes a clean-install test.

## Stage 2 — First client-side wave

1. Focus Pause
2. Screenshot Tools
3. Item Tooltip Plus
4. Minimal HUD
5. Server List Plus
6. Death Recovery

### Client-side gate

- No keybind conflicts; configurations remain independent.
- No client-only class loads on the server.
- The wave works with several modules installed together.
- Basic compatibility is evidenced.

## Stage 3 — Controls, interface, and accessibility

7. Classic Controls
8. Better Chat
9. Classic Interface Fixes
10. Classic Audio Mixer
11. Sound Captions
12. Visual Accessibility
13. Tool Care

## Stage 4 — Inventory and crafting

14. Inventory Sorter
15. Inventory Flow
16. Storage Helper
17. Crafting Comfort
18. Furnace Helper

### Inventory gate

- No duplication or loss.
- Rejected transactions behave correctly.
- Metadata and durability are preserved.
- Multiplayer is tested.

## Stage 5 — World, backup, and diagnostics

19. Safe World
20. World Manager
21. World Creation Plus
22. Beta Debug Toolkit
23. Better Beta Profiles

Better Beta Profiles evolves the former Beta Tweaks Config concept and is never mandatory. See `docs/decisions/0003-module-autonomy-and-optional-companion.md` for the confirmed, program-wide decision that no module (including this one) may depend on an optional Companion/Config Hub, Mod Menu, GCAPI, or Glass Networking, and that the Companion itself is never a mandatory core.

### World gate

- Backup and rollback pass.
- Writes are atomic and formats versioned.
- A copied existing world passes.
- Abrupt shutdown, low disk space, and corrupt configuration are exercised.

## Stage 6 — Building and conveniences

24. Builder's Precision
25. Classic Convenience
26. Labels & Display
27. Classic Storage Backports
28. Builder Utilities
29. Classic Transport & Tethering

## Stage 7 — Creative, resources, and server

30. Classic Creative Tools
31. Classic Resource Packs
32. Open to LAN
33. Classic Server Rules

### Backport gate

- Preservation profile activates no modern feature.
- Persistent IDs and removal behavior are documented.
- Recipes are configurable.
- Saves, client, and server pass.

## Stage 8 — Deep fixes

34. Classic Block Fixes
35. Multiplayer Sync Fixes
36. Lighting Fixes
37. Render Fixes
38. Classic Performance
39. Beta Stability Fixes

Beta Stability Fixes remains last because it must be driven by reproduced bugs accumulated through the program.

### Engine gate

- The bug is reproduced and covered by a regression test.
- Profiling exists where applicable.
- Compatibility is tested.
- A risky change to traditional Beta technical behavior can be enabled independently where appropriate.
