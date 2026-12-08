CAPTAIN AMERICA: SUPER SOLDIER PC — SUIT & MOD INJECTOR GUIDE
==================================================================

1. Launch CASS_ModInjector.exe (or click "Suits & Mods" inside CASS_KeyMapper.exe).
2. Quick Suit Swapper:
   - Lets you immediately wear the Classic 1940s Suit or Ultimates WWII Suit right from the start of the game, or restore the Default Tactical Suit anytime.
3. Creating or Installing Custom Captain America Suit Mods:
   - Click "Extract Base Suits" to export the original character & shield bundles into:
     Mods\_Extracted_Original_Suits\art\characters\
   - Place any custom suit mod folder inside Mods\<YourModName>\ preserving the folder layout, e.g.:
     Mods\EndgameStealthSuit\art\characters\captainamerica.data
     Mods\EndgameStealthSuit\art\characters\captainamerica.dict
   - Or drop an RPCS3 YAML patch (*.yml) inside Mods\<YourModName>\ to auto-install into Engine\rpcs3\patches\imported_patch.yml.
   - Select the mod in CASS_ModInjector.exe and click "Inject Selected Mod" (close the game first).
   - Click "Restore Originals" anytime to revert to untouched backups in Engine\Backup\OrigAssets\.
