# Platform qualification

- Qualification date: 2026-07-16
- Target: Minecraft Java Edition Beta 1.7.3, client and dedicated server
- Status: **Build-qualified**; client, dedicated-server, MultiMC, and hosted CI gates are **PENDING** runtime validation.

## Qualified build tuple

| Dependency | Exact identity | Origin / license | Evidence and rationale | Status |
| --- | --- | --- | --- | --- |
| Java | Temurin 17.0.19+10 AMD64 | Eclipse Adoptium; GPL-2.0 with Classpath Exception | Absolute-path Java/javac/probe and full build pass | **PROVEN for build**; runtime pending |
| Gradle Wrapper | 8.12.1 | Gradle; Apache-2.0 | Same line as StationAPI; distribution SHA-256 `8d97a97984f6cbd2b85fe4c60a743440a347544bf18818048e611f5288d46c94` | **PROVEN for build** |
| Fabric Loom | 1.10.5 | Fabric Maven/FabricMC; MIT | Maven module declares JVM 17; build passes | **PROVEN for build** |
| Babric Loom extension | 1.10.5 | Glass Babric Maven | Maven module declares JVM 17; build passes | **PROVEN for build** |
| Biny mappings | `b1.7.3+e1fe071:v2` | Glass Maven / mapping repository; CC0-1.0 | Exact StationAPI release mapping line; compile/remap pass | **PROVEN for build** |
| Fabric Loader | 0.18.4 | Fabric Maven/FabricMC; Apache-2.0 | Aligned with the official Babric Clean MultiMC package | **PROVEN for build**; runtime pending |
| StationAPI | 2.0.0-alpha.6.2; tag `2fa8169dcdf80c8530a4730c2f84ea47de32a92e` | ModificationStation; MIT | Tagged alpha accepted for the active Beta API; build passes | **PROVEN for build**; runtime pending |
| Sponge Mixin | `0.17.0+mixin.0.8.7` | Resolved through Fabric Loader; MIT | Dependency report; no direct conflicting runtime | **PROVEN for build**; runtime pending |
| MixinExtras | 0.5.0 | Resolved through Fabric Loader | Dependency report; transitive only | **PROVEN for build**; runtime pending |
| Log4j API | 2.17.2 | Maven Central; Apache-2.0 | Aligned logging backend | **PROVEN for build**; runtime pending |
| Log4j Core | 2.17.2 | Maven Central; Apache-2.0 | Required backend implementation for StationAPI | **PROVEN for build**; runtime pending |
| JUnit | 5.11.4 | Maven Central; EPL-2.0 | Unit test passes with Gradle 8.12.1 | **PROVEN for build** |

StationAPI transitively requires UnsafeEvents `e31096e`, TypeTools `0.8.3`, and Spasm `0.2.2`.

## Build evidence

With `JAVA_HOME` set to the absolute Temurin 17 path, `.\gradlew.bat clean check build` completed all tasks successfully. The final minimal remapped artifact was **4,793 bytes** with SHA-256 `3BEB4629B0EB44FA888CC572C1D96DCBC9A67719AEE40673CA05AB216C846F67`. It contains only metadata with exact dependency predicates, empty Mixin configuration, entrypoint classes, and the audit-pending license notice.

## Remaining qualification gates (Runtime Verification - PENDING)

The following gates are explicitly marked as **PENDING** validation. They must be manually validated in the launcher (MultiMC) and on a dedicated server test, using the checklist before any release qualification:
- Client launch in MultiMC: **PENDING**
- Dedicated server launch and entrypoint loading: **PENDING**
- World creation and chunk validation: **PENDING**
- Mixins and metadata runtime validation: **PENDING**
- Sanitized logs capture and review: **PENDING**
