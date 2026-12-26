import AppKit

// Listen for Spotify launches without polling or changing the Spotify bundle.
let workspace = NSWorkspace.shared
let spotify = "/Applications/Spotify.app"
let home = FileManager.default.homeDirectoryForCurrentUser
let folder = home.appendingPathComponent("Library/Application Support/Spotify Glass")
let launcher = home.appendingPathComponent("Applications/Spotify Glass.app")
if CommandLine.arguments.dropFirst().first == "--pin" {
    try pinSpotify(URL(fileURLWithPath:spotify,isDirectory:true),launcher)
    exit(0)
}
var lastSwitch = Date.distantPast
func check(_ client: NSRunningApplication) {
    guard client.bundleIdentifier == "com.spotify.client", client.bundleURL?.path == spotify,
          Date().timeIntervalSince(lastSwitch) > 2,
          FileManager.default.fileExists(atPath:launcher.path),
          FileManager.default.fileExists(atPath:folder.appendingPathComponent("Apps/xpui/index.html").path),
          let version = Bundle(url: URL(fileURLWithPath: spotify))?.object(forInfoDictionaryKey:"CFBundleShortVersionString") as? String,
          let stored = try? String(contentsOf:folder.appendingPathComponent(".spotify-glass"), encoding:.utf8),
          version == stored.trimmingCharacters(in:.whitespacesAndNewlines) else {return}
    let process = Process(), pipe = Pipe()
    process.executableURL = URL(fileURLWithPath:"/bin/ps")
    process.arguments = ["-ww","-o","command=","-p",String(client.processIdentifier)]
    process.standardOutput = pipe
    guard (try? process.run()) != nil else {return}
    let args = String(decoding:pipe.fileHandleForReading.readDataToEndOfFile(),as:UTF8.self)
    guard args.trimmingCharacters(in:.whitespacesAndNewlines) == spotify + "/Contents/MacOS/Spotify",
          !client.isTerminated else {return}
    lastSwitch = Date()
    workspace.openApplication(at:launcher,configuration:NSWorkspace.OpenConfiguration(), completionHandler:nil)
}
let observer = workspace.notificationCenter.addObserver(forName:NSWorkspace.didLaunchApplicationNotification,object:nil,queue:.main) { event in
    if let app = event.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication { check(app) }
}
RunLoop.main.run()
import Foundation

typealias Tile = [String: Any]

func updatedDock(_ tiles: [Tile], spotify: URL, launcher: URL) throws -> [Tile]? {
    var kept = [Tile]()
    var slot: Int?
    var original: Tile?
    for tile in tiles {
        let info = tile["tile-data"] as? Tile
        let file = info?["file-data"] as? Tile
        let raw = file?["_CFURLString"] as? String ?? ""
        let path = URL(string: raw)?.path
        if path == launcher.path || path == spotify.path {
            if slot == nil { slot = kept.count }
            if path == spotify.path { original = tile }
        } else {
            kept.append(tile)
        }
    }
    if original != nil && kept.count + 1 == tiles.count { return nil }
    if let native = original {
        kept.insert(native, at: slot ?? kept.count)
    } else {
        let info: Tile = [
            "file-label":"Spotify", "bundle-identifier":"com.spotify.client",
            "file-type":41, "file-data":["_CFURLString":spotify.absoluteString,"_CFURLStringType":15] as Tile,
            "book":try spotify.bookmarkData(options:.minimalBookmark, includingResourceValuesForKeys:nil,relativeTo:nil)
        ]
        kept.insert(["tile-type":"file-tile","tile-data":info], at:slot ?? kept.count)
    }
    return kept
}

func pinSpotify(_ spotify: URL, _ launcher: URL) throws {
    let key = "persistent-apps" as CFString, domain = "com.apple.dock" as CFString
    guard let tiles = CFPreferencesCopyAppValue(key,domain) as? [Tile] else { exit(1) }
    guard let updated = try updatedDock(tiles,spotify:spotify,launcher:launcher) else { return }
    CFPreferencesSetAppValue(key,updated as CFArray,domain)
    guard CFPreferencesAppSynchronize(domain) else { exit(1) }
    print("changed")
}
