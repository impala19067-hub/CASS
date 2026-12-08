# Captain America: Super Soldier — PC Edition (`CASS`)

> **Transparency Note:** Under the hood, this package runs the PlayStation 3 edition (`BLUS30642`) inside a **hidden, locked-down RPCS3 runtime** (`Engine\ShieldCore\CASSEngine.exe`, based on RPCS3 v0.0.44 with PS3 system firmware v4.93, launched headless via `--no-gui` by `CASS.exe`). All native emulator menus, popups, dev tools, and shortcuts are stripped/suppressed so it boots, plays, and behaves like a standalone Windows PC game.

---

## Download

The complete distribution is too large for one GitHub release asset.

1. Open the **[latest GitHub Release](../../releases/latest)**.
2. Under **Assets**, download **all four** archive parts:
   - `CaptainAmerica-PC-Standalone.zip.part001`
   - `CaptainAmerica-PC-Standalone.zip.part002`
   - `CaptainAmerica-PC-Standalone.zip.part003`
   - `CaptainAmerica-PC-Standalone.zip.part004`
3. Download [`Join-CASSArchive.ps1`](Join-CASSArchive.ps1) or keep this repository's copy of the script.
4. Put the script and **all four parts** in the **same folder**. Do not rename or open the `.part*` files.
5. In PowerShell, open that folder and run:

```powershell
.\Join-CASSArchive.ps1
```

The script checks that all four parts are present, joins them in numbered order, and creates `CaptainAmerica-PC-Standalone.zip`.

If Windows blocks script execution, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\Join-CASSArchive.ps1
```

Then extract `CaptainAmerica-PC-Standalone.zip` and run `CASS.exe` from the extracted folder. Do not delete the original `.part*` files until extraction is complete and the game starts successfully.

---

## Included Files & Tools

| File / Folder | Purpose |
|---|---|
| `CASS.exe` | Standalone PC game launcher, low-level keyboard/mouse/trackpad input translator, DPI-aware camera controller, borderless fullscreen manager, tamper guard, and Captain America system tray controller. |
| `CASS_KeyMapper.exe` | Visual custom keybinding, mouse speed/deadzone, FPS lock (`30 / 50 / 60 / Max`), render scale, and sprint-mode configurator (`pc_keybinds.ini`). Automatically syncs PC key prompts into the game on save. |
| `CASS_ModInjector.exe` | Suit swapper and custom mod injector (`Mods\` folder) supporting streaming `game.psarc` / `bootup.psarc` asset replacement and RPCS3 `.yml` patches with automatic backups. |
| `pc_keybinds.ini` | Plain-text user configuration loaded at startup and **hot-reloaded live** while playing. |
| `Mods\` | Drop custom character suit mods or `.yml` patches here (see `Mods\README_MODS.txt`). |
| `Engine\` *(Hidden)* | Locked runtime (`ShieldCore\CASSEngine.exe`), firmware, shaders, and extracted `BLUS30642` game data. |

---

## Features

1. **PC Keyboard, Mouse & Trackpad Controls:**
   - **DPI-Aware Camera Look:** Translates mouse & laptop trackpad deltas into smooth Right Stick camera motion (`MouseSpeed` multiplier + `Right Stick Lerp Factor` + `CameraDeadzone` noise filter + `Invert Y` option), with automatic cursor edge-recentering.
   - **Real PC Sprint (`LeftShift`) vs Walk/Jog:** Uses RPCS3's `Analog Limiter` (`Walk/Run`) so normal movement jogs smoothly (~50% stick) and holding `LeftShift` engages 100% Full Sprint (`SprintHoldMode=True`, toggleable in KeyMapper).
   - **Dedicated Single-Key Combat & Shield Abilities:** Focus Attack (`1`), Weaponize (`2`), Ground Takedown (`3`), Super Soldier (`4`), Tagged Ricochet (`Q`), Aimed Precision Throw (`G`), Shield Smash (`Z`), Shield Slam (`X`), Charging Star (`F`), Quick Throw (`R`), Shield Block/Deflect (`Y` / Right-Click), Counter/Skip (`T`), Grab/Stun (`E`), Jump/Dodge (`Space`), Tactical Vision (`Tab`), Map/Intel (`M`), Pause (`Esc`).
   - **Menu Helpers:** Scroll wheel navigates menus & save slots (`WheelMenuNav=True`), Left-Click confirms when unbound (`LeftClickConfirm=True`), and `Enter` confirms menus.
   - **Display & Tray Controls:** Borderless Fullscreen toggle (`F11` or `Alt+Enter`), Mouse Lock toggle (`Left Alt`), custom Captain America shield cursor, and Captain America system tray/taskbar branding.

2. **Dynamic In-Game PC Button Prompts (`bootup.psarc` NLOC Patch):**
   - Saving keys in `CASS_KeyMapper.exe` automatically patches `/art/fe/localization/english.data` inside `bootup.psarc` (from `Engine\Backup\bootup.psarc.orig`) so in-game text prompts such as `PRESS [SPACE] TO START`, `SKIP [T]`, and `ATTACK [H]` reflect your chosen PC keys.

3. **Performance & Stability Tuning:**
   - Pre-configured for Vulkan on discrete NVIDIA GPUs (`Async Recompiler with Shader Interpreter`, `Shader Compiler Threads: 10`, `Write Color Buffers: false`, `Relaxed ZCULL Sync: true`, `Accurate ZCULL stats: false`, `FidelityFX Super Resolution`, `Preferred SPU Threads: 4`, 80 ms 16-bit audio with time-stretching).
   - All RPCS3 hotkeys (`F11` video recording, `F12` screenshot, `Esc` exit fullscreen, `Ctrl+L`, `Backspace` PS Button overlay) and info popups (`Welcome to RPCS3`) are disabled so they never interrupt gameplay or drop FPS.

4. **Suit & Mod Injector (`CASS_ModInjector.exe`):**
   - Built-in **Quick Suit Swapper** (Default Tactical, Classic 1940s, Ultimates WWII) + **Extract Base Suits** for modders + custom mod injection & 1-click original restore.

---

