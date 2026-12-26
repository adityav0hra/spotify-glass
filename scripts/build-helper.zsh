#!/bin/zsh
set -eu
cd "${0:A:h}/.."
work=$(mktemp -d)
for arch in x86_64 arm64; do
  swiftc -target "$arch-apple-macos12" -O -whole-module-optimization -module-name SingleDock \
    -file-prefix-map "$PWD"=. -Xfrontend -no-serialize-debugging-options theme/SingleDock.swift -o "$work/$arch"
done
mkdir -p dist
lipo -create "$work/x86_64" "$work/arm64" -output dist/SingleDock
codesign --force --sign - dist/SingleDock
codesign --verify --strict dist/SingleDock
