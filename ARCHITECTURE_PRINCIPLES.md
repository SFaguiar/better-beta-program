# Architecture principles

1. Keep each mod independently useful and independently releasable.
2. Separate deterministic domain logic from StationAPI, Minecraft, filesystem, rendering, and networking integration.
3. Prefer StationAPI events and public APIs; use the smallest possible Mixin only after documenting the missing hook.
4. Avoid `@Overwrite`; constrain injection points, validate assumptions, and fail visibly when a hook no longer matches.
5. Keep client-only classes unreachable from dedicated-server class loading.
6. Unit-test isolated planning, validation, migration, and transaction logic.
7. Treat manual client/server testing as a release gate, not optional evidence.
8. Version persistent formats and plan removal/migration before writing save data.
9. Preserve Beta behavior by default; QoL and backports remain explicit, bounded choices.
