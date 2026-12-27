# Zoo Tycoon 2 on SteamOS / Proton

An unofficial, open-source compatibility recipe for the **Windows Zoo Tycoon 2 Ultimate Collection** (base game, Endangered Species, African Adventure, Marine Mania and Extinct Animals). This is not a native port, a game download, a cracked executable or an official Microsoft/Valve project. Bring your own legally obtained game files. No game assets are bundled.

## Status

- Steam Deck / x86-64 SteamOS: community reports of working gameplay using Proton and DirectX 9 dependencies, including a September 2026 report using `d3dx9`. This repository has not independently run the game yet.
- Apple Silicon macOS: experimental via [FX Steam Launcher](https://github.com/fxgl/steamac), running ARM64 SteamOS with Proton/FEX. Game-specific 32-bit and graphics compatibility is **unverified**. Proton does not run directly on macOS.
- Automated tests cover argument validation, dry-run behavior and Protontricks command construction, not gameplay.

## Setup on Steam Deck / SteamOS

1. In Desktop Mode install Protontricks from Discover. For other Linux distributions, follow [Protontricks installation](https://github.com/Matoking/protontricks).
2. Install your own Ultimate Collection Windows edition. If you have an installer, add it as a non-Steam game first, force a Proton compatibility tool, and run it. After installation, locate its `zt.exe` inside its prefix, then change the existing shortcut's Target and Start In to the executable and its containing directory so the installed prefix is retained. If the shortcut's app ID changes, use the new ID and make sure the installer and game data remain available in the prefix. For a legitimately obtained already-installed copy, add `zt.exe` directly.
3. In Steam, open the shortcut's Properties > Compatibility, force a current Proton tool, and run once to create the prefix. Record its ID. Do not select a prefix belonging to any other game.
4. From a terminal in Desktop Mode:

   ```sh
   git clone https://github.com/snenenenenenene/zoo-tycoon-2-proton.git
   cd zoo-tycoon-2-proton
   ./setup.sh --list
   ./setup.sh --appid YOUR_NUMERIC_ID --dry-run
   ./setup.sh --appid YOUR_NUMERIC_ID
   ```

5. Launch from Steam. If necessary, try the optional Windows XP compatibility setting in the same dedicated prefix:

   ```sh
   ./setup.sh --appid YOUR_NUMERIC_ID --xp
   ```

The script uses Protontricks to install `d3dx9` and optionally set Windows XP mode. Winetricks downloads dependencies from its configured upstream sources; review any prompts. It does not modify SteamOS itself or change the default Wine prefix.

## Apple Silicon Mac (experimental)

Install the official release of [FX Steam Launcher](https://github.com/fxgl/steamac/releases/latest), accept Valve's license yourself, install SteamOS and sign into Steam. Enable Desktop Mode and share only a folder containing your authorized game files with SteamOS. Run the SteamOS steps above inside the guest, not on macOS. ARM64 availability of Protontricks and 32-bit Windows translation must be verified; if Protontricks cannot find the correct prefix or the guest cannot run a 32-bit game, stop and report that blocker. No CrossOver is required by this workflow.

## Troubleshooting

- For black textures or failed startup: try a different available Proton version, then compare the default DXVK path against `PROTON_USE_WINED3D=1 %command%` in Steam's launch options. Remove the override if it creates a regression. The latter is a diagnostic fallback, not a confirmed fix.
- For a fullscreen startup failure, try the game's windowed mode in its settings, if available.
- For logs, set `PROTON_LOG=1 %command%` in the game's Steam launch options; inspect the resulting `steam-<appid>.log` in the guest home folder. Redact personal paths before sharing.
- Use Steam Input's keyboard/mouse template as a starting point.
- If original disc DRM prevents launch, a working compatible licensed edition is required; this project does not bypass copy protection.

## Gameplay verification checklist

- [ ] Main menu and new zoo load.
- [ ] Place paths, fences, buildings and animals without black textures or crashes.
- [ ] Save, exit and reload a zoo.
- [ ] Endangered Species features and animals available.
- [ ] African Adventure features and animals available.
- [ ] Marine Mania aquatic animals and tanks available.
- [ ] Extinct Animals prehistoric animals and activities available.
- [ ] Report SteamOS, Proton, hardware and renderer versions, plus observed failures.

## Evidence and tools

- [Steam Deck setup report, including 2026 follow-up](https://www.reddit.com/r/SteamDeck/comments/wzkfou/)
- [Protontricks dependency report and 2026 confirmation](https://www.reddit.com/r/ZooTycoon/comments/1jlzd5q/)
- [Valve Proton](https://github.com/ValveSoftware/Proton)
- [Protontricks](https://github.com/Matoking/protontricks)
- [FX Steam Launcher](https://github.com/fxgl/steamac)

## Tests

`bash tests/test_setup.sh` uses mocked commands, so it does not install dependencies or touch real prefixes.

## License

MIT for the scripts and documentation only. Game assets, trademarks and third-party tools remain their respective owners’ property.
