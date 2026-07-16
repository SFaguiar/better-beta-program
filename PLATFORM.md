# Platform

## Supported baseline

- Minecraft Java Edition Beta 1.7.3.
- Babric-compatible Fabric Loader and mappings.
- StationAPI.
- Java 17 selected explicitly per project and launcher instance.
- Pinned Gradle Wrapper and compatible Loom/Ploceus plugin.
- Sponge Mixin only where public APIs and events cannot provide a stable hook.
- MultiMC for manual execution; Prism Launcher is unsupported for this program.

Exact qualified versions, commits, licenses, and test evidence belong in `docs/research/PLATFORM_QUALIFICATION.md`. Dynamic versions, open ranges, `latest`, `+`, and snapshots are prohibited in reproducible builds.

Java 8, MCP, and Risugami ModLoader are legacy-only. Forge, FML, ModLoaderMP, modern-version Fabric stacks, and globally installed Gradle are outside the baseline.
