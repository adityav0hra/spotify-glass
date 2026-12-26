#!/bin/zsh
set -eu
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd "${0:A:h}"
source theme/paths.zsh
check_targets
check_agent
if [[ ! -e "$support" && ! -e "$launcher" && ! -e "$agent" ]]; then
  print "Spotify Glass is already removed."
  exit 0
fi
if ps -ax -o command= | grep -F "/Spotify.app/Contents/MacOS/Spotify " | grep -Fq -- "--app-directory=$support/Apps"; then
  fail "Quit Spotify with Command-Q, then run Uninstall.command again."
fi
backup="$HOME/.Trash/Spotify Glass removed $(uuidgen)"
mkdir -p "$backup"
stop_agent
if [[ -e "$launcher" ]]; then mv "$launcher" "$backup/"; fi
if [[ -e "$support" ]]; then mv "$support" "$backup/"; fi
print "Spotify Glass moved to Trash. Open Spotify normally."
