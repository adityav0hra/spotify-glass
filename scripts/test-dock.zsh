#!/bin/zsh
set -eu
cd "${0:A:h}/.."
{
  print 'import Foundation'
  sed -n '/^typealias Tile/,$p' theme/SingleDock.swift
  cat <<'SWIFT'
let stock = URL(fileURLWithPath:"/Applications/Spotify.app",isDirectory:true)
let glass = URL(fileURLWithPath:"/Users/Test User/Applications/Spotify Glass.app",isDirectory:true)
let other = URL(fileURLWithPath:"/Applications/Other.app",isDirectory:true)
func tile(_ url:URL) -> Tile { ["tile-data":["file-data":["_CFURLString":url.absoluteString]]] }
func check(_ input:[URL],_ expected:[URL]?) throws {
  let actual = try updatedDock(input.map(tile),spotify:stock,launcher:glass)
  let urls = actual?.map { tile -> URL in
    let info = tile["tile-data"] as! Tile
    return URL(string:(info["file-data"] as! Tile)["_CFURLString"] as! String)!
  }
  precondition(urls == expected)
}
try check([stock,other],nil)
try check([other,glass],[other,stock])
try check([other],[other,stock])
try check([glass,other,stock],[stock,other])
try check([stock,glass,other],[stock,other])
try check([stock,stock],[stock])
print("Dock checks passed")
SWIFT
} | swift -
