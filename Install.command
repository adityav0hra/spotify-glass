#!/bin/zsh
set -eu
umask 077
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd "${0:A:h}"
source theme/paths.zsh
check_targets
spotify=/Applications/Spotify.app
apps="$spotify/Contents/Resources/Apps"
[[ -f "$apps/xpui.spa" ]] || fail "Install the Spotify desktop app in /Applications first."
version=$(plutil -extract CFBundleShortVersionString raw "$spotify/Contents/Info.plist")
print "Preparing Spotify Glass for Spotify $version..."
mkdir -p "$HOME/Applications" "$HOME/Library/Application Support" "$HOME/.Trash"
work=$(mktemp -d "$HOME/Library/Application Support/.spotify-glass.XXXXXXXX")
trap 'if [[ -d "$work" ]]; then mv "$work" "$HOME/.Trash/Spotify Glass staging $(uuidgen)"; fi' EXIT
new="$work/Spotify Glass"
root="$new/Apps/xpui"
app="$work/Spotify Glass.app"
mkdir -p "$root"
ditto -x -k "$apps/xpui.spa" "$root"
css="$root/xpui-snapshot.css"
for selector in PbMBx95owTmQYYdfnp3j BPRPH_jrStQIw2m2qfDl OaXGHrbiWJI_moHj0__w HrbnNN7vkqezs06y4T6p; do
  grep -qF "$selector" "$css" || fail "Spotify $version has a different interface. No changes made. Tested on 1.3.14.3042."
done
grep -qF '</body>' "$root/index.html" || fail "Unknown Spotify interface. No changes made."
cp "$apps/login.spa" "$apps/native-licenses.html" "$new/Apps/"
printf '\n' >> "$css"
cat theme/glass.css theme/backdrop.css >> "$css"
cat theme/glass.js theme/position.js > "$root/glass.js"
sed -i '' 's|</body>|<script defer src="/glass.js"></script></body>|' "$root/index.html"
icon="$spotify/Contents/Resources/AppIcon.icns"
sips -s format png "$icon" --out "$root/glass-logo.png" >/dev/null
if [[ "${1:-}" != "--plain" ]] && wallpaper=$(osascript -l JavaScript theme/wallpaper.js 2>/dev/null) && [[ -f "$wallpaper" ]] && sips -s format jpeg "$wallpaper" --out "$root/desktop.jpg" >/dev/null 2>&1; then
  print "Using your current wallpaper."
else
  print "Using plain charcoal."
fi
print -r -- "$version" > "$new/.spotify-glass"
osacompile -o "$app" theme/Launcher.applescript
plutil -replace CFBundleIdentifier -string "$bundle_id" "$app/Contents/Info.plist"
plutil -replace LSUIElement -bool YES "$app/Contents/Info.plist"
plutil -remove CFBundleIconName "$app/Contents/Info.plist" 2>/dev/null || true
cp "$icon" "$app/Contents/Resources/applet.icns"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
# Preserve an existing optional local launch helper during a theme refresh.
if [[ -x "$support/SingleDock" && ! -L "$support/SingleDock" ]]; then
  cp -p "$support/SingleDock" "$new/SingleDock"
fi
# Keep previous managed files available for recovery.
backup="$HOME/.Trash/Spotify Glass backup $(uuidgen)"
if [[ -e "$support" || -e "$launcher" ]]; then
  mkdir "$backup"
  if [[ -e "$support" ]]; then mv "$support" "$backup/"; fi
  if [[ -e "$launcher" ]]; then mv "$launcher" "$backup/"; fi
fi
mv "$new" "$support"
mv "$app" "$launcher"
rmdir "$work"
print "Installed. Quit Spotify with Command-Q, then open Spotify Glass in ~/Applications."
