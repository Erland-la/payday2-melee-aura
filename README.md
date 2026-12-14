# Melee Aura

A [SuperBLT](https://superblt.znix.xyz/) mod for **PAYDAY 2 (64-bit)**. Whenever you perform a melee attack, every enemy within an adjustable radius around you gets hit as well (multi-target), with a visual range ring projected around your position.

## Features

- **Multi-target melee aura:** Melee attacks hit **all enemies inside the radius** at once, rather than just the single target you aim at (skipping the primary target already hit by your vanilla swing).
- **Adjustable radius (1–100 m):** Configure the exact range in **Options > Mod Options > Melee Aura** (`Radius (metres)`).
- **On-screen range ring:** A screen-projected ring visualizes the active radius around you. It can be toggled off via **Show range circle** and changes color when **Instant kill** is enabled.
- **Weapon damage scaling or Instant kill:** Aura hits use your equipped melee weapon's damage (including charge level and damage multipliers), or eliminate targets instantly when **Instant kill** is enabled.
- **Optional keybind:** Toggle the aura on or off mid-heist via **Options > Mod Keybinds**, with an on-screen HUD notification.
- **Target filtering:** Automatically ignores converted enemies (Jokers).
- **Persistent settings:** Your preferences are saved automatically between sessions in `mods/saves/`.

## Single-Player Enforcement

This mod is locked to **offline / single-player mode only** (`single_player`). The solo-only restriction is enforced directly in the code and saved configuration, ensuring that the aura remains inactive in online or public lobbies.

The button for disabling the single-player restriction is there, but it doesn't actually do anything. It's intentional. It's just for ragebait. ^^

## Installation

1. Install **SuperBLT (64-bit)** in your **PAYDAY 2** directory and launch the game once.
2. Download the release `.zip` and extract the `MeleeAura` folder into `PAYDAY 2/mods/` (make sure `mod.txt` is directly inside the mod folder).
3. Start the game and check your SuperBLT log for `[KillAura] melee aura loaded` and `[KillAura] ring loaded (projected)`.
4. Adjust your preferred radius and optional keybind in **Options > Mod Options** and **Options > Mod Keybinds**.

## File Structure

- `mod.txt` — Mod metadata, SuperBLT hooks, and keybind registration.
- `lua/core.lua` — Shared state, settings persistence, `is_allowed()` / `toggle()` logic, and solo-only lock.
- `lua/melee_aura.lua` — Hooks `PlayerStandard:_do_melee_damage` and `PlayerStandard:_calc_melee_hit_ray` to apply area-of-effect melee hits.
- `lua/ring.lua` — Hooks `GameSetup:update` to render the projected range ring around the player.
- `lua/menu.lua` — Registers localization strings and **Mod Options** menu controls.
- `lua/toggle.lua` — Keybind script used to toggle the aura in-game.

## Limitations

- The aura checks 3D distance around the player and ignores walls or line-of-sight obstacles.
- Projected ring geometry may not appear at all or may appear distorted on certain maps.
- Not tested against every custom enemy type or every mod combination.

## Disclaimer

Unofficial fan-made mod, not affiliated with Overkill Software or Starbreeze. Use at your own risk.

## License

[MIT](LICENSE)
