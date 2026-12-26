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
