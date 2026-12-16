#!/usr/bin/env bash
# macOS専用。ios/ を自動生成して縦固定・輸出規制の質問免除を設定
set -euo pipefail
[ -d ios ] || npx cap add ios
P=ios/App/App/Info.plist
PB=/usr/libexec/PlistBuddy
$PB -c "Delete :UISupportedInterfaceOrientations:2" -c "Delete :UISupportedInterfaceOrientations:1" "$P" || true
$PB -c "Add :ITSAppUsesNonExemptEncryption bool false" "$P" || true
npx capacitor-assets generate --ios
npx cap sync ios
