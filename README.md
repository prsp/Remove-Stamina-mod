# X5 Remove Stamina

**X5 Remove Stamina** is a standalone Arma 3 addon by **X5XFiRE**.

The mod removes stamina and fatigue effects for the player, with optional support for AI teammates. It also includes weapon-sway control, respawn re-application, persistent in-game settings, and Full Screen NVG support.

> **CBA is NOT required.**

---

## Features

### Player
- Disable Stamina
- Disable Fatigue
- Reset Fatigue to 0
- Disable Weapon Sway
- Re-apply selected settings after Respawn

### AI Teammates
- Apply the selected settings to AI teammates in the player's group
- Automatically apply settings to AI that join the group later
- Enable or disable AI support from the X5 settings menu

### Standalone Settings
X5 Remove Stamina includes its own in-game settings interface.

Available options:

| Setting | Description |
|---|---|
| **Remove Stamina** | Disable stamina for the player and affected AI |
| **Remove Fatigue** | Disable fatigue and reset current fatigue |
| **No Weapon Sway** | Set Custom Aim Coefficient to 0 |
| **Affect AI Teammates** | Apply selected settings to group AI |
| **Reapply on Respawn** | Re-apply selected settings after the player respawns |

Settings are saved to the player's **Arma 3 profile** and are restored automatically when the mod initializes.

### Full Screen NVG

The addon also includes Full Screen NVG configuration for supported vanilla NVG classes by removing their optics model.

This is handled through the addon configuration and does not require CBA.

> **Compatibility note:** Modded NVGs that explicitly define their own `modelOptics` may override this configuration and may require a separate compatibility patch.

---

## Requirements

- **Arma 3**
- **No CBA required**
- No other external dependency

---

## Installation

1. Download the release.
2. Copy the mod folder into your Arma 3 installation directory.
3. Start Arma 3 Launcher.
4. Add **X5 Remove Stamina** to your loaded mods.
5. Launch the game.

Example:

```
@X5 Remove Stamina
└── Addons
    └── DisableStamina.pbo
```

---

## Using the Settings

After loading the mod into a mission:

1. Open the player's **Action Menu**.
2. Select **X5 Remove Stamina Settings**.
3. Configure the options you want.
4. Select **SAVE SETTINGS**.

The selected settings are applied immediately.

---

## Default Settings

The default configuration is:

- Remove Stamina: **ON**
- Remove Fatigue: **ON**
- No Weapon Sway: **ON**
- Affect AI Teammates: **ON**
- Reapply on Respawn: **ON**

---

## Multiplayer

The addon is designed to work in **SP and MP**.

The effects are applied locally to units controlled by the client. AI teammates are affected when they are local to the player.

---

## Technical

X5 Remove Stamina is built as a standalone addon using Arma 3's native SQF and config systems.

The addon does **not** depend on:

- CBA_A3
- Extended Event Handlers
- Mission-specific scripts
- Description.ext configuration

The core functionality is packaged inside the addon PBO.

---

## Credits

**Author:** X5XFiRE

**Addon:** X5 Remove Stamina

**Game:** Arma 3

---

## License

This project is provided as-is for use with Arma 3.

Please respect the original game assets and the licenses of any third-party content used alongside this addon.

---

## Project

GitHub repository:

**prsp/Remove-Stamina-mod**

Steam Workshop:

**X5 Remove Stamina**

---

**X5XFiRE**
