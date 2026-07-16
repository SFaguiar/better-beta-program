# Platform qualification

- Qualification date: 2026-07-16
- Target: Minecraft Java Edition Beta 1.7.3, client and dedicated server
- Status: build-qualified; client, dedicated-server, MultiMC, and hosted CI gates pending

## Qualified build tuple

| Dependency | Exact identity | Origin / license | Evidence and rationale |
| --- | --- | --- | --- |
| Java | Temurin 17.0.19+10 AMD64 | Eclipse Adoptium; GPL-2.0 with Classpath Exception | Absolute-path Java/javac/probe and full build pass |
| Gradle Wrapper | 8.12.1 | Gradle; Apache-2.0 | Same line as StationAPI release; distribution SHA-256 `8d97a97984f6cbd2b85fe4c60a743440a347544bf18818048e611f5288d46c94` |
| Fabric Loom | 1.10.5 | Fabric Maven/FabricMC; MIT | Maven module declares JVM 17; build passes |
| Babric Loom extension | 1.10.5 | Glass Babric Maven; source checkout `7dba08040ab18114e9da974cf1ac29223965ae8f` has no license file | Maven module declares JVM 17; build passes; source must not be copied |
| Biny mappings | `b1.7.3+e1fe071:v2` | Glass Maven / mapping repository; CC0-1.0 | Exact StationAPI release mapping line; compile/remap pass |
| Fabric Loader | 0.19.3 | Fabric Maven/FabricMC; Apache-2.0 | Current StationAPI development line; compile/remap pass; manual launcher comparison with 0.18.4 remains |
| StationAPI | 2.0.0-alpha.6.2; tag `2fa8169dcdf80c8530a4730c2f84ea47de32a92e`; Modrinth `lpvJITem` | ModificationStation/Modrinth; MIT | Tagged alpha accepted for the active Beta API; build passes. Published JAR SHA-512 `10cede1e30d136c0fdde638308549d81e0a8797e358c200ee3271f6c075b43623e5f0058dcec1bc7741e39ded97708a38fcadd8df4d2e3a3e80bfd138c3db622` |
| Sponge Mixin | `0.17.3+mixin.0.8.7` | Resolved through Fabric Loader; MIT | Dependency report; no direct conflicting runtime |
| MixinExtras | 0.5.4 | Resolved through Fabric Loader | Dependency report; transitive only |
| SLF4J | 2.0.9 resolved | Maven Central; MIT | Runtime resolution; logging facade |
| Log4j binding | 2.17.2 | Maven Central; Apache-2.0 | StationAPI-aligned logging backend |
| JUnit | 5.11.4 | Maven Central; EPL-2.0 | Unit test passes with Gradle 8.12.1 |

StationAPI transitively requires exact UnsafeEvents `e31096e`, TypeTools `0.8.3`, and Spasm `0.2.2`. Maven Forge is only the proven host for TypeTools; Forge/FML is not a dependency. The Glass `snapshots` repository is consulted, but no selected version contains `SNAPSHOT`.

## Build evidence

With `JAVA_HOME` set only for the process to the absolute Temurin 17 path and `GRADLE_USER_HOME` inside workspace `_downloads`, `gradlew.bat clean check build` completed 10 tasks successfully. The final minimal remapped artifact was 4,765 bytes with SHA-256 `DDFCF9E0D970B292D18D7F8592CEA6FCAAE85E03EB873A644CCFAE8C3AF2EA0F`. It contains only metadata with exact dependency predicates, empty Mixin configuration, three entrypoint classes, and the audit-pending license notice.

## Rejected alternatives and conflicts

- Loom 1.17.12/Babric extension 1.16.1 and 1.15.3/1.15.3: rejected by actual Java 17 builds because their Gradle module metadata requires JVM 21.
- StationAPI tag build plugin `fabric-loom 1.9-SNAPSHOT`: rejected because snapshots violate reproducibility.
- StationAPI untagged develop commit `12ce2d463d7653968208001afa5e6e5401e020fc`: research only; do not consume an untagged commit under the tagged module version.
- Example Loader 0.17.3/mappings `4cbd9c8`: older than the selected StationAPI line.
- Launcher Loader 0.18.4: retained for the required MultiMC comparison; not silently substituted.
- Gradle 9.5.1: works on Java 17 itself, but was paired with Loom lines requiring Java 21 and emits an incompatible-toolchain result for this baseline.
- Global Gradle, shell-default Java 21, dynamic versions, open ranges, and modern Fabric-only stacks: prohibited/outside baseline.

## Remaining qualification gates

Client and dedicated server have not yet been launched. The Babric launcher package carries Loader 0.18.4 while the build uses 0.19.3. MultiMC must run Babric Clean and StationAPI Baseline on the absolute Java 17 path, after which `runClient`, `runServer`, and hosted CI can be accepted. Until then the environment is build-qualified, not release-qualified.
