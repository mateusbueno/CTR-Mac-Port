# Mods ported from CTR-ModSDK

These mods are Lua ports of modules from [CTR-ModSDK](https://github.com/CTR-tools/CTR-ModSDK) (`mods/Modules`).
The originals are MIPS patches for the PS1 executable, so they cannot be used directly. Each port reimplements the
behavior with the Lua mod API (see [MODDING.md](MODDING.md)) and can be toggled in the in-game Mods menu.

| Mod | Original module | What it does | Notes |
|-----|-----------------|--------------|-------|
| `ReservesMeter` | ReservesMeter | Turbo reserves bar (red / yellow / green / blue when full) | 1 player only. Position is `POS_X`/`POS_Y` at the top of `main.lua`. |
| `InputDisplay` | InputDisplay | Shows player 1 buttons and left stick while racing | |
| `FrameMS` | FrameMS | Shows the last frame time in ms | |
| `SpeedrunIGT` | SpeedrunIGT | In-game timer, counted only while racing, saved across sessions | Simplified: no split editor or memcard splits. Reset with L1+R1+Select while paused. |

Not ported because the Lua API cannot reach what they change: CharacterRandomizer, EngineSelect, Freecam,
MirrorModeV2, CustomCups, ExtraDifficulty/AdvDifficulty (need game tables, menus or camera and render hooks).
Retro-Fueled was already in this repo.
