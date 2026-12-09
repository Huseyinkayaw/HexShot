#!/bin/bash
# HexShot.app'i derler, yerel (ad-hoc) olarak imzalar ve /Applications'a kurar.
set -euo pipefail
cd "$(dirname "$0")"
APP="build/HexShot.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
xcrun swiftc -O -target arm64-apple-macos14.0 -o "$APP/Contents/MacOS/HexShot" Sources/main.swift
cp Info.plist "$APP/Contents/Info.plist"
# Kalıcı yerel imza: bu Mac'te "Hex Dev" anahtar zinciri varsa onunla imzala (izinler her derlemede sıfırlanmaz).
# Yoksa (ör. GitHub'dan indiren biri) ad-hoc imzayla devam eder.
HEXKC="$HOME/Library/Application Support/HexSigning/hex-signing.keychain-db"
if [[ -f "$HEXKC" ]]; then
  security unlock-keychain -p "$(cat "$(dirname "$HEXKC")/keychain-password")" "$HEXKC"
  SIGN=(--keychain "$HEXKC" --sign "Hex Dev")
else
  SIGN=(--sign - -r='designated => identifier "local.hexshot.app"')
fi
codesign --force "${SIGN[@]}" "$APP"
echo "Derlendi: $(pwd)/$APP"

if [[ "${1:-}" != "--no-install" ]]; then
  pkill -x HexShot 2>/dev/null || true
  rm -rf /Applications/HexShot.app
  cp -R "$APP" /Applications/HexShot.app
  echo "Kuruldu: /Applications/HexShot.app"
fi
