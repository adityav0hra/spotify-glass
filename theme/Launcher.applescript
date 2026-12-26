on run
    set support to (POSIX path of (path to home folder)) & "Library/Application Support/Spotify Glass/"
    set spotifyPath to "/Applications/Spotify.app"
    try
        set currentVersion to do shell script "/usr/bin/plutil -extract CFBundleShortVersionString raw /Applications/Spotify.app/Contents/Info.plist"
    on error
        display alert "Spotify is missing" message "Install Spotify in Applications and run Install.command again."
        return
    end try
    try
        do shell script "test -f " & quoted form of (support & "Apps/xpui/index.html")
        set installedVersion to do shell script "/bin/cat " & quoted form of (support & ".spotify-glass")
    on error
        set installedVersion to ""
    end try
    if installedVersion is not currentVersion then
        display alert "Refresh Spotify Glass" message "Spotify changed. Run Install.command again to check compatibility. Opening standard Spotify now."
        do shell script "/usr/bin/open " & quoted form of spotifyPath
        return
    end if
    try
        do shell script "/usr/bin/pgrep -x Spotify"
        do shell script "/usr/bin/open " & quoted form of spotifyPath
    on error
        do shell script "/usr/bin/open " & quoted form of spotifyPath & " --args " & quoted form of ("--app-directory=" & support & "Apps")
    end try
end run
