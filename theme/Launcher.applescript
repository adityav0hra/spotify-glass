use framework "AppKit"
use scripting additions

on run
    set support to (POSIX path of (path to home folder)) & "Library/Application Support/Spotify Glass/"
    set spotifyPath to "/Applications/Spotify.app"
    set launchFlag to "--app-directory=" & support & "Apps"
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
    set clients to current application's NSRunningApplication's runningApplicationsWithBundleIdentifier:"com.spotify.client"
    repeat with clientRef in clients
        set client to contents of clientRef
        if (client's bundleURL()'s |path|() as text) is spotifyPath then
            set pidText to (client's processIdentifier()) as text
            set commandLine to do shell script "/bin/ps -ww -o command= -p " & pidText
            if commandLine contains launchFlag then
                do shell script "/usr/bin/open " & quoted form of spotifyPath
                return
            end if
            client's terminate()
            repeat 100 times
                if (client's isTerminated()) as boolean then exit repeat
                delay 0.1
            end repeat
            if not ((client's isTerminated()) as boolean) then
                display alert "Spotify is still running" message "Quit Spotify with Command-Q and open Spotify Glass again."
                return
            end if
        end if
    end repeat
    do shell script "/usr/bin/open -n " & quoted form of spotifyPath & " --args " & quoted form of launchFlag
end run
