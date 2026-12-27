#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
export CALL_LOG="$tmp/log"
cat > "$tmp/uname" <<'MOCK'
#!/bin/bash
printf 'Linux\n'
MOCK
cat > "$tmp/protontricks" <<'MOCK'
#!/bin/bash
printf '%s\n' "$*" >> "$CALL_LOG"
MOCK
chmod +x "$tmp/uname" "$tmp/protontricks"
export PATH="$tmp:$PATH"
"$root/setup.sh" --list
"$root/setup.sh" --appid 3456789012 --xp
[[ $(cat "$CALL_LOG") == $'-l\n3456789012 d3dx9\n3456789012 winxp' ]]
: > "$CALL_LOG"
"$root/setup.sh" --appid 3456789012 --dry-run --xp
[[ ! -s $CALL_LOG ]]
for id in abc 0 4294967296 '1; echo bad'; do
  if "$root/setup.sh" --appid "$id"; then exit 1; fi
done
if "$root/setup.sh" --appid; then exit 1; fi
if "$root/setup.sh" --list --xp; then exit 1; fi
printf 'All setup tests passed.\n'
