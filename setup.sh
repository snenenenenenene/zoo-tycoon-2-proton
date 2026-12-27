#!/usr/bin/env bash
# Configure an existing, dedicated Zoo Tycoon 2 Proton prefix. No game files are distributed.
set -euo pipefail
usage() {
  cat <<'HELP'
Usage:
  ./setup.sh --list
  ./setup.sh --appid ID [--xp] [--dry-run]

First add your installed Windows Zoo Tycoon 2 (zt.exe) as a non-Steam game,
force Proton in Steam, and launch once to initialize its prefix. --list shows IDs.
Installs the d3dx9 Winetricks dependency. --xp also sets Windows XP for this prefix.
--dry-run prints the commands without running them. No SteamOS system changes.
HELP
}
fail() { printf 'Error: %s\n' "$*" >&2; exit 1; }
appid= list=0 xp=0 dry=0
while (($#)); do
  case "$1" in
    --help|-h) usage; exit 0;;
    --list) list=1; shift;;
    --appid) (($# >= 2)) || fail '--appid requires a numeric ID'; appid=$2; shift 2;;
    --xp) xp=1; shift;;
    --dry-run) dry=1; shift;;
    *) fail "Unknown argument: $1";;
  esac
done
[[ $(uname -s) == Linux ]] || fail 'Run inside SteamOS/Linux, not on the macOS host.'
if ((list)); then
  [[ -z $appid && $xp == 0 && $dry == 0 ]] || fail '--list cannot be combined with other options'
else
  [[ $appid =~ ^[1-9][0-9]{0,9}$ ]] || fail 'Provide the numeric app ID of your dedicated Zoo Tycoon 2 shortcut.'
  ((10#$appid <= 4294967295)) || fail 'App ID is out of range.'
fi
if command -v protontricks >/dev/null 2>&1; then
  runner=(protontricks)
elif command -v flatpak >/dev/null 2>&1 && flatpak info com.github.Matoking.protontricks >/dev/null 2>&1; then
  runner=(flatpak run com.github.Matoking.protontricks)
else
  fail 'Install Protontricks from Discover (SteamOS desktop mode) or your Linux package manager.'
fi
if ((list)); then exec "${runner[@]}" -l; fi
run() {
  printf '+ '; printf '%q ' "$@"; printf '\n'
  if (( ! dry )); then "$@"; fi
}
# Explicit ID: never infer a prefix or change the default Wine prefix.
# Require a game-specific ID; user verifies it matches --list before applying.
run "${runner[@]}" "$appid" d3dx9
if ((xp)); then run "${runner[@]}" "$appid" winxp; fi
if ((dry)); then printf 'Dry run only. No prefix modified.\n'; else printf 'Dependency setup completed. Launch via Steam and verify the game.\n'; fi
