# X5 Holster Weapons

Standalone weapon-on-back / holster system ported from the legacy `AALSSW.sqf` script.

## Current actions

- Hide weapon
- Put primary weapon on back
- Take primary weapon back
- Preserve the primary weapon's saved weapon items
- Recreate the holster actions after respawn
- Clean up the back weapon holder on death

## Source

The implementation is based on the supplied legacy `AALSSW.sqf` script. The original mission-level `[] execVM "AALSSW.sqf";` entry point has been replaced by the X5 addon function system.

## Status

**Development / first addon port.**

The first port focuses on the core weapon-on-back flow. The legacy inventory-interrupt, vehicle-specific handling and some legacy animation/network behavior have not yet been fully ported.

Test with vanilla weapons first before expanding compatibility with complex weapon mods.

No CBA dependency.
