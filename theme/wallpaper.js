// Read the selected wallpaper file only. No desktop screenshots.
ObjC.import('AppKit')
function run() {
  const url = $.NSWorkspace.sharedWorkspace.desktopImageURLForScreen($.NSScreen.mainScreen)
  return url.path.js
}
