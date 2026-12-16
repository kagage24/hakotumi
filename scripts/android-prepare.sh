#!/usr/bin/env bash
# android/ を毎回自動生成してアプリ設定を当てる（CIとローカル共通）
set -euo pipefail
[ -d android ] || npx cap add android
M=android/app/src/main/AndroidManifest.xml
grep -q screenOrientation "$M" || sed -i 's#<activity#<activity android:screenOrientation="portrait"#' "$M"
sed -i "s/versionCode [0-9]*/versionCode ${VERSION_CODE:-1}/" android/app/build.gradle
sed -i "s/versionName \"[^\"]*\"/versionName \"${VERSION_NAME:-1.0}\"/" android/app/build.gradle
npx capacitor-assets generate --android
npx cap sync android
