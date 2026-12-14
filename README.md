# Melee Aura

A [SuperBLT](https://superblt.znix.xyz/) mod for **PAYDAY 2 (64-bit)**. Whenever you perform a melee attack, every enemy within an adjustable radius around you gets hit too (multi-target), with a visual range ring projected around your position[cite: 1, 2, 3, 4].

## Features

- **Multi-target melee aura:** Melee attacks hit **all enemies inside the radius** at once, rather than just the single target you aim at (skipping the primary target already hit by your vanilla swing)[cite: 2].
- **Adjustable radius (1–100 m):** Configure the exact range in **Options > Mod Options > Melee Aura** (`Radius (metres)`)[cite: 1, 3].
- **On-screen range ring:** A screen-projected ring visualizes the active radius around you (can be toggled off via **Show range circle**, and changes color when **Instant kill** is enabled).
- **Weapon damage scaling or Instant kill:** Aura hits use your equipped melee weapon's damage (including charge level and damage multipliers), or eliminate targets instantly when **Instant kill** is turned on[cite: 2, 3].
- **Optional keybind:** Toggle the aura on or off mid-heist via **Options > Mod Keybinds** with an on-screen HUD notification[cite: 1, 3, 5, 6].
- **Target filtering:** Automatically ignores converted enemies (Jokers)[cite: 2].
- **Persistent settings:** Your preferences are saved automatically between sessions in `mods/saves/`[cite: 1].

## Single-Player Enforcement

This mod is locked to **offline / single-player mode only** (`single_player`)[cite: 1]. The solo-only restriction is enforced directly in code and saved configuration so the aura remains inactive in online or public lobbies button for changing that setting do nothing its juse for ragebait^^.

## Installation

1. Install **SuperBLT (64-bit)** in your **PAYDAY 2** directory and launch the game once.
2. Download the release `.zip` and extract the `MeleeAura` folder into `PAYDAY 2/mods/` (make sure `mod.txt` is directly inside the mod folder).
3. Start the game and check your SuperBLT log for `[KillAura] melee aura loaded` and `[KillAura] ring loaded (projected)`[cite: 2].
4. Adjust your preferred radius and optional keybind in **Options > Mod Options**[cite: 3, 6].

## File Structure

- `mod.txt` — Mod metadata, SuperBLT hooks, and keybind registration[cite: 6].
- `lua/core.lua` — Shared state, settings persistence, `is_allowed()` / `toggle()` logic, and solo-only lock.
- `lua/melee_aura.lua` — Hooks `PlayerStandard:_do_melee_damage` and `PlayerStandard:_calc_melee_hit_ray` to apply area-of-effect melee hits[cite: 2].
- `lua/ring.lua` — Hooks `GameSetup:update` to render the projected range ring around the player[cite: 4].
- `lua/menu.lua` — Registers localization strings and **Mod Options** menu controls[cite: 3].
- `lua/toggle.lua` — Keybind script used to toggle the aura in-game[cite: 5, 6].

## Limitations

- The aura checks 3D distance around the player and ignores walls or line-of-sight obstacles.
- Projected ring geometry may not appear at all or appear distorted across map.
- Not tested against every custom enemy type or every mod combination.

## Disclaimer

Unofficial fan-made mod, not affiliated with Overkill Software or Starbreeze. Use at your own risk.

## License

[MIT](LICENSE)
