# Compatibility policy

Compatibility claims require a recorded version tuple, artifact checksum, instance composition, side, scenario, and result. “Loads once” is not sufficient for a release claim.

Every mod must declare client/server requirements, configuration ownership, keybindings, Mixins, persistent data, IDs, removal behavior, and known conflicts. Dedicated-server tests must prove that no client-only class is loaded. Multi-mod tests must cover keybind, metadata, Mixin, configuration, and behavior conflicts.

The Preservation profile must not silently activate modern content or progression changes. Backports require explicit install/configuration and save-removal documentation.
