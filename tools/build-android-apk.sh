#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT="$ROOT/castlevania_mx_source_code_26.06.10.yyp"
BUILD_ROOT="/home/eran/Roms/androidgames/castlevania_mx_build/.gmbuild_dynamic"
CACHE="$BUILD_ROOT/cache"
TEMP="$BUILD_ROOT/temp"
RUNTIME="/home/eran/.local/share/GameMakerStudio2-Beta/Cache/runtimes/runtime-2024.1400.4.968"
USER_DIR="/home/eran/.config/GameMakerStudio2-Beta/eboodnero_4998381"
PREFABS="/home/eran/.local/share/GameMakerStudio2-Beta/Prefabs"
PACKAGE="com.mordenkainen.castlevaniamx"
GRADLE_ROOT="$CACHE/Android/Default"
APP_DIR="$GRADLE_ROOT/$PACKAGE"
MAIN_DIR="$APP_DIR/src/main"
OUT_APK="/home/eran/Roms/androidgames/castlevania_mx.dynamic-aspect.apk"
LOG="/home/eran/Roms/androidgames/castlevania_mx.dynamic-aspect.build.log"

rm -rf "$CACHE" "$TEMP"
mkdir -p "$CACHE" "$TEMP"

export JAVA_HOME=/opt/android-studio/jbr
export ANDROID_HOME=/home/eran/AndroidSDK
export ANDROID_SDK_ROOT=/home/eran/AndroidSDK

set +e
"$RUNTIME/bin/igor/linux/x64/Igor" \
  --project="$PROJECT" \
  --runtimePath="$RUNTIME" \
  --user="$USER_DIR" \
  --prefabs="$PREFABS" \
  --cache="$CACHE" \
  --temp="$TEMP" \
  --runtime=VM \
  --config=Default \
  --of="$OUT_APK" \
  android Package >"$LOG" 2>&1
igor_status=$?
set -e

if ! grep -q 'BUILD SUCCESSFUL' "$LOG"; then
  echo "Igor failed with status $igor_status; last log lines:" >&2
  tail -220 "$LOG" >&2
  exit 1
fi

if [[ ! -d "$MAIN_DIR" ]]; then
  echo "Generated Android project not found: $MAIN_DIR" >&2
  exit 1
fi

# GameMaker generates API 26+ adaptive icon XML files named @drawable/icon.
# Some launchers/system splash paths keep resolving those XML wrappers, which made
# debugging icon changes ambiguous. Use the density PNGs directly instead.
rm -f "$MAIN_DIR"/res/drawable-*-v26/icon.xml

# Android 12+ always shows a system splash before app content. Make that handoff
# black/transparent so the user sees GameMaker's configured splash asset instead
# of a separate launcher-icon flash first.
mkdir -p "$MAIN_DIR/res/drawable-nodpi" "$MAIN_DIR/res/values" "$MAIN_DIR/res/values-v31"
python3 - <<'PY'
from pathlib import Path
from PIL import Image
p = Path('/home/eran/Roms/androidgames/castlevania_mx_build/.gmbuild_dynamic/cache/Android/Default/com.mordenkainen.castlevaniamx/src/main/res/drawable-nodpi/transparent_splash_icon.png')
Image.new('RGBA', (432, 432), (0, 0, 0, 0)).save(p)
PY
cat > "$MAIN_DIR/res/values/styles.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="CmxLaunchTheme" parent="Theme.AppCompat.NoActionBar">
        <item name="android:windowNoTitle">true</item>
        <item name="android:windowActionBar">false</item>
        <item name="android:windowFullscreen">true</item>
        <item name="android:windowBackground">@android:color/black</item>
    </style>
</resources>
XML
cat > "$MAIN_DIR/res/values-v31/styles.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="CmxLaunchTheme" parent="Theme.AppCompat.NoActionBar">
        <item name="android:windowNoTitle">true</item>
        <item name="android:windowActionBar">false</item>
        <item name="android:windowFullscreen">true</item>
        <item name="android:windowBackground">@android:color/black</item>
        <item name="android:windowSplashScreenBackground">@android:color/black</item>
        <item name="android:windowSplashScreenAnimatedIcon">@drawable/transparent_splash_icon</item>
        <item name="android:windowSplashScreenIconBackgroundColor">@android:color/black</item>
    </style>
</resources>
XML
python3 - <<'PY'
from pathlib import Path
p = Path('/home/eran/Roms/androidgames/castlevania_mx_build/.gmbuild_dynamic/cache/Android/Default/com.mordenkainen.castlevaniamx/src/main/AndroidManifest.xml')
s = p.read_text()
s = s.replace('android:theme="@style/Theme.AppCompat.NoActionBar"', 'android:theme="@style/CmxLaunchTheme"')
p.write_text(s)
PY

cd "$GRADLE_ROOT"
./gradle/gradlew --no-daemon ":$PACKAGE:assembleRelease"

SIGNED_APK="$APP_DIR/build/outputs/apk/release/$PACKAGE-release.apk"
if [[ ! -f "$SIGNED_APK" ]]; then
  echo "Expected Gradle APK not found: $SIGNED_APK" >&2
  exit 1
fi
cp "$SIGNED_APK" "$OUT_APK"
zipalign -c -p 4 "$OUT_APK" >/dev/null
apksigner verify --verbose "$OUT_APK"
aapt dump badging "$OUT_APK" | grep -E "package:|sdkVersion|targetSdkVersion|application-label:'|application-icon|launchable-activity|native-code" | sed -n '1,32p'
sha256sum "$OUT_APK"
