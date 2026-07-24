# Platform

## Supported baseline

- Minecraft Java Edition Beta 1.7.3.
- Babric-compatible Fabric Loader and mappings.
- StationAPI.
- Java 17 selected explicitly per project and launcher instance.
- Pinned Gradle Wrapper and compatible Loom/Ploceus plugin.
- Sponge Mixin only where public APIs and events cannot provide a stable hook.
- MultiMC is the Better Beta Program's current and officially documented
  environment for manual execution, qualification, and evidence
  collection. Prism Launcher is not currently used by the project; it may
  be treated as an optional compatible alternative after separate
  validation, but it is never a dependency, requirement, or replacement
  for the documented MultiMC procedures (see
  `docs/decisions/0003-module-autonomy-and-optional-companion.md`). Manual
  installation and other Babric-compatible launchers remain equally
  valid, and no launcher is a runtime dependency of any mod.

Exact qualified versions, commits, licenses, and test evidence belong in `docs/research/PLATFORM_QUALIFICATION.md`. Dynamic versions, open ranges, `latest`, `+`, and snapshots are prohibited in reproducible builds.

Java 8, MCP, and Risugami ModLoader are legacy-only. Forge, FML, ModLoaderMP, modern-version Fabric stacks, and globally installed Gradle are outside the baseline.
