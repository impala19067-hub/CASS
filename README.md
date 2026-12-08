# Captain America: Super Soldier — PC Edition (`CASS`)

> **Transparency Note:** Under the hood, this package runs the PlayStation 3 edition (`BLUS30642`) inside a **hidden, locked-down RPCS3 runtime** (`Engine\ShieldCore\CASSEngine.exe`, based on RPCS3 v0.0.44 with PS3 system firmware v4.93, launched headless via `--no-gui` by `CASS.exe`). All native emulator menus, popups, dev tools, and shortcuts are stripped/suppressed so it boots, plays, and behaves like a standalone Windows PC game.

---

## Download

The complete distribution is too large for one GitHub release asset. Download all four `.part001` through `.part004` files from the latest GitHub Release, place them in the same folder, and run:

```powershell
.\Join-CASSArchive.ps1
```

The script restores `CaptainAmerica-PC-Standalone.zip`. Extract the restored archive to install and run the game.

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

## Known Bugs & Limitations

- **Why It Uses a Hidden RPCS3 Runtime (Not a Pure Recompiled Native `.exe`):** PS3 `BLUS30642` (`EBOOT.BIN`) is compiled for PowerPC64 and the Cell SPU architecture, with machine code that calls the closed PS3 SDK (`dev_flash` / RSX GPU). There is no automated conversion that turns these binaries directly into standalone native PC `.exe` code; the RPCS3 LLVM CPU/SPU recompiler and Vulkan backend are required at runtime.
- **Analog Camera Emulation:** Camera rotation maps 2D mouse/trackpad deltas onto emulated Right Stick axes (`I/J/K/L` + RPCS3 stick lerp/multiplier). Very tiny movements below `CameraDeadzone` are intentionally ignored to stop jitter.
- **Mixed Graphical HUD Button Icons:** Text-rendered prompts from `english.data` (`NLOC`) display PC keys, while standalone graphic HUD/QTE sprite icons baked inside textures in the 4.1 GB `game.psarc` remain PS3 controller symbols unless manually modded with custom textures.
- **First-Visit Shader Micro-Stutters:** Async shader compilation avoids long freezes, though brand-new areas still build Vulkan/LLVM caches once per shader (`Engine\ShieldCore\cache\`).
- **Tamper Protection Limits:** `Engine\` is marked Hidden+System, runtime YAML configs are locked Read-Only while running, external games in `ShieldCore\games\` are blocked, and `CASS.exe` verifies `BLUS30642` `EBOOT.BIN` & `PARAM.SFO`. However, no offline PC distribution can stop an administrator from viewing hidden files or inspecting compiled binaries.
- **First-Time Install Wait (~30–60s):** The distributable `.zip` omits the duplicate 3.93 GB cached `dev_hdd0\game\BLUS30642INST` copy to save download size; the game automatically installs its HDD data once from `game.psarc` on first launch.

---

## Future Modification & Modding Possibilities

Yes—this build is directly moddable! Here is what you can modify or build next:

1. **Custom Captain America Suits & Shield Skins (`Mods\<ModName>\art\characters\`):**
   - Use **Extract Base Suits** in `CASS_ModInjector.exe` to export `captainamerica.data/.dict` (and `classiccostumeextra`, `ultimatescostumeextra`, `shield`, `gameplayshield`). These use Next Level Games' `.dict` + `.data` bundle format (PS3 GTF/DDS textures + meshes). Repack or re-skin textures and inject via `CASS_ModInjector.exe`.
2. **Graphical QTE / HUD Icon Replacement (`game.psarc` `/art/fe/`):**
   - Extract `/art/fe/febundleglobal_res.data`, `febundleingame_res.data`, and `hud.data` from `game.psarc`, swap the remaining graphical DualShock button sprites for PC key sprites, and inject the modded `.data/.dict` via `Mods\`.
3. **Gameplay & Memory Patches (`Engine\ShieldCore\patches\imported_patch.yml`):**
   - Create RPCS3 YAML PPU/SPU memory patches for custom FOV, disabling blur/bloom, infinite Focus meter, all-costume unlocks from Prologue, enemy AI speed, or 60 FPS delta-time tuning, and drop them into `Mods\<ModName>\`.
4. **Audio, Dialogue & Bink Video Mods:**
   - Replace Wwise `.bnk` soundbanks (`/art/wwiseaudio/`) or intro `.bik` movies inside `game.psarc` via `CASS_ModInjector.exe`.
5. **Engine Config Tweakers (`bootup.psarc` `/ini/*.cfg` & `NLOC` text):**
   - Edit `/ini/demo1.cfg`, `/ini/releasetweakerfilter.txt`, or `/art/fe/localization/*.data` in `bootup.psarc` to alter strings, credits, or debug/tweaker flags.
6. **Hard Limits (Not Easily Moddable Without Reversing C++):** Adding new campaign missions, levels, or custom game logic requires reverse-engineering compiled PowerPC `EBOOT.BIN`.
