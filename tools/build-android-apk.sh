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

# Keep GameMaker's generated API 26+ adaptive icon XML files. This matches the
# Castlevania ReVamped build that successfully used `${options_dir}/../icon.png`
# for every legacy/adaptive icon slot; launchers expect the adaptive wrappers on
# modern Android.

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
if 'android.permission.VIBRATE' not in s:
    s = s.replace('<uses-permission android:name="android.permission.INTERNET" />', '<uses-permission android:name="android.permission.INTERNET" />\n    <uses-permission android:name="android.permission.VIBRATE" />')
p.write_text(s)

# GameMaker's GML device_vibrate() crashes this runner on Android touch input.
# Patch the generated GLSurfaceView to perform native Android haptics for
# virtual-control touch downs instead. This is Java-side, so it does not route
# through the unstable GML device_vibrate path.
view = Path('/home/eran/Roms/androidgames/castlevania_mx_build/.gmbuild_dynamic/cache/Android/Default/com.mordenkainen.castlevaniamx/src/main/java/com/mordenkainen/castlevaniamx/DemoGLSurfaceView.java')
vs = view.read_text()
if 'import android.view.HapticFeedbackConstants;' not in vs:
    vs = vs.replace('import android.view.MotionEvent;\n', 'import android.view.MotionEvent;\nimport android.view.HapticFeedbackConstants;\n')
helper = '''\n\tprivate void cmxHapticForVirtualControls(MotionEvent event)\n\t{\n\t\tint action = event.getActionMasked();\n\t\tif (action != MotionEvent.ACTION_DOWN && action != MotionEvent.ACTION_POINTER_DOWN) {\n\t\t\treturn;\n\t\t}\n\n\t\tint index = event.getActionIndex();\n\t\tfloat x = event.getX(index);\n\t\tfloat y = event.getY(index);\n\t\tfloat w = Math.max(1.0f, getWidth());\n\t\tfloat h = Math.max(1.0f, getHeight());\n\n\t\t// Match the ReVamped-style virtual controls generously in raw view pixels:\n\t\t// D-pad lower-left, face/shoulder buttons right side, START/SELECT top-center.\n\t\tboolean inDpad = (x <= w * 0.30f && y >= h * 0.38f);\n\t\tboolean inButtons = (x >= w * 0.68f && y >= h * 0.20f);\n\t\tboolean inStartSelect = (x >= w * 0.34f && x <= w * 0.66f && y <= h * 0.20f);\n\n\t\tif (inDpad || inButtons || inStartSelect) {\n\t\t\tperformHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY);\n\t\t}\n\t}\n'''
if 'private void cmxHapticForVirtualControls' not in vs:
    marker = '    public boolean onTouchEvent(final MotionEvent event) {'
    vs = vs.replace(marker, helper + '\n' + marker)
if 'cmxHapticForVirtualControls(event);' not in vs:
    vs = vs.replace('    public boolean onTouchEvent(final MotionEvent event) {\n\n\t\tint source = event.getSource();', '    public boolean onTouchEvent(final MotionEvent event) {\n\n\t\tcmxHapticForVirtualControls(event);\n\n\t\tint source = event.getSource();')
view.write_text(vs)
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
