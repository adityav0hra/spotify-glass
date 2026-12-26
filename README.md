# Spotify Glass for macOS

A dark glass theme for the Spotify desktop app. It uses a blurred copy of your wallpaper behind the library, player and lyrics. Search results float over the music, and the background stays in place as lyrics scroll.

## Install

1. Install [Spotify for Mac](https://www.spotify.com/download/mac/) in Applications, sign in and quit with **⌘Q**.
2. Download **Spotify-Glass-macOS-v1.1.0.zip** from [Releases](https://github.com/adityav0hra/spotify-glass/releases/latest), unzip it and keep the folder together. The release ZIP includes the Intel and Apple silicon helper. GitHub’s automatic source ZIP requires Swift developer tools for single-icon mode.
3. Double-click **Install.command**. Press **Return** to enable Single Dock mode or enter **n** for manual mode.
4. In Single Dock mode, click **Spotify** in the Dock. In manual mode, open **Spotify Glass** with Spotlight or from `~/Applications`.

### How Single Dock mode works

The installer keeps one regular Spotify shortcut, replaces a pinned Glass launcher if present, and adds Spotify if neither was pinned. Your Dock may briefly refresh. Leave the Glass launcher unpinned.

A local login helper listens for ordinary Spotify launches, including from Finder. It briefly restarts a standard session with the theme. This can interrupt playback. The helper leaves themed sessions and launches with special arguments alone. It runs under your account through `~/Library/LaunchAgents/local.spotifyglass.singledock.plist`. If macOS asks about background items, allow it only if you want automatic theming.

To disable automatic theming, quit Spotify, rerun the installer and choose **n**. This removes the helper. Use the original Spotify app for standard mode or open Spotify Glass for the theme.

If Terminal does not open, inspect the scripts first. Type `zsh ` with a trailing space in Terminal, drag **Install.command** into the window and press Return. The installer accepts `--single-dock`, `--manual` and `--plain`. The bundled helper is locally signed and has no Apple notarization. If macOS blocks it, use manual mode or build from source with Swift developer tools. No administrator password is needed.

## Privacy and appearance

The installer builds the launcher locally and copies Spotify’s interface files from your own installation. The original Spotify app stays intact. The theme adds no analytics or external downloads.

The default installer saves a JPEG of your current wallpaper inside the local theme folder. The wallpaper is visible to the themed Spotify client. It does not capture windows or record the screen. For plain charcoal, append ` --plain` to the Terminal command before pressing Return. Reinstall to refresh the wallpaper.

Share the original ZIP, never the installed files in `~/Library/Application Support/Spotify Glass`. Those include your wallpaper and Spotify’s own resources.

## Compatibility and updates

Tested with Spotify **1.3.14.3042** on Apple silicon. This unofficial theme depends on Spotify’s desktop interface and launch options. Other builds may render differently. The installer checks for required styles before replacing a previous installation.

After Spotify updates, the launcher opens standard Spotify until you run the installer again. If the compatibility check fails, use regular Spotify until the theme is updated. Reinstalling moves the previous managed files to Trash.

## Remove

Quit Spotify and run **Uninstall.command**. It unloads the login helper and moves the managed launcher, login item and theme directory to Trash. The standard Spotify Dock shortcut stays available. Your Spotify app, account and library stay in place.

This independent project is unaffiliated with Spotify or Apple.


## Building the helper

With Xcode Command Line Tools installed, run `zsh scripts/test-dock.zsh` and `zsh scripts/build-helper.zsh`. The second command produces `dist/SingleDock`. Release ZIPs include this executable in `theme/`. When installing directly from source, the installer builds the helper for the local Mac.
