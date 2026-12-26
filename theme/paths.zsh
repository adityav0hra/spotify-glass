# Shared installation paths. Never replace an unrelated folder or launcher.
support="$HOME/Library/Application Support/Spotify Glass"
launcher="$HOME/Applications/Spotify Glass.app"
bundle_id=local.spotifyglass.launcher
fail() { print -u2 -- "$1"; exit 1; }
check_targets() {
  if [[ -e "$support" || -L "$support" ]]; then
    [[ ! -L "$support" && -f "$support/.spotify-glass" ]] || fail "Existing folder is unmanaged. Left untouched: $support"
  fi
  if [[ -e "$launcher" || -L "$launcher" ]]; then
    [[ ! -L "$launcher" && "$(plutil -extract CFBundleIdentifier raw "$launcher/Contents/Info.plist")" == "$bundle_id" ]] || fail "Existing launcher is unmanaged. Left untouched: $launcher"
  fi
}

agent_id=local.spotifyglass.singledock
agent="$HOME/Library/LaunchAgents/$agent_id.plist"
domain="gui/$(id -u)"
check_agent() {
  if [[ -e "$agent" || -L "$agent" ]]; then
    [[ ! -L "$agent" && "$(plutil -extract Label raw "$agent")" == "$agent_id" &&
       "$(plutil -extract ProgramArguments.0 raw "$agent")" == "$support/SingleDock" ]] ||
       fail "Unrelated login item left untouched: $agent"
  fi
}
stop_agent() {
  if [[ -f "$agent" ]]; then
    if launchctl print "$domain/$agent_id" >/dev/null 2>&1; then
      launchctl bootout "$domain" "$agent" || fail "Could not stop Spotify Glass. No files replaced."
    fi
    mv "$agent" "$backup/"
  fi
}
