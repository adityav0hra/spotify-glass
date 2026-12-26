# Spotify Glass for macOS

A dark glass theme for the Spotify desktop app. It uses a blurred copy of your wallpaper behind the library, player and lyrics. Search results float over the music, and the background stays in place as lyrics scroll.

## Install

1. Install [Spotify for Mac](https://www.spotify.com/download/mac/) in Applications, sign in and quit with **⌘Q**.
2. Unzip Spotify Glass. Keep the scripts and the **theme** folder together.
3. Double-click **Install.command**. When Terminal says “Installed”, open **Spotify Glass** from your personal Applications folder. In Finder, press **⇧⌘G** and enter `~/Applications`.

Open **Spotify Glass** with Spotlight (⌘Space) or from ~/Applications. Glass runs as a background launcher, so only Spotify appears in the Dock while playing. Leave both apps unpinned to avoid a duplicate shortcut. Opening Glass while standard Spotify is running restarts Spotify and may interrupt playback. Opening Glass again while themed leaves the current session running. To switch back, quit with ⌘Q and launch the original Spotify app.

If the script does not open, inspect it first. In Terminal, type `zsh ` with a trailing space, drag **Install.command** into the window and press Return. No admin password or developer tools are needed.

## Privacy and appearance

The installer builds the launcher locally and copies Spotify’s interface files from your own installation. The original Spotify app stays intact. The theme adds no analytics or external downloads.

The default installer saves a JPEG of your current wallpaper inside the local theme folder. The wallpaper is visible to the themed Spotify client. It does not capture windows or record the screen. For plain charcoal, append ` --plain` to the Terminal command before pressing Return. Reinstall to refresh the wallpaper.

Share the original ZIP, never the installed files in `~/Library/Application Support/Spotify Glass`. Those include your wallpaper and Spotify’s own resources.

## Compatibility and updates

Tested with Spotify **1.3.14.3042** on Apple silicon. This unofficial theme depends on Spotify’s desktop interface and launch options. Other builds may render differently. The installer checks for required styles before replacing a previous installation.

After Spotify updates, the launcher opens standard Spotify until you run the installer again. If the compatibility check fails, use regular Spotify until the theme is updated. Reinstalling moves the previous managed files to Trash.

## Remove

Quit Spotify and run **Uninstall.command**. It moves only the managed launcher and theme directory to Trash. Your Spotify app, account and library stay in place.

This independent project is unaffiliated with Spotify or Apple.
