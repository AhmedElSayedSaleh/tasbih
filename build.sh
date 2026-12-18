#!/usr/bin/env bash
# Builds a signed, installable APK without Gradle.
# Requires: JDK 17 at $JAVA_HOME and Android SDK (platform 34, build-tools 34.0.0) at $ANDROID_HOME.
set -euo pipefail
cd "$(dirname "$0")"

export JAVA_HOME="${JAVA_HOME:-$HOME/Android/jdk}"
ANDROID_HOME="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$ANDROID_HOME/build-tools/34.0.0"
PLATFORM="$ANDROID_HOME/platforms/android-34/android.jar"
PATH="$JAVA_HOME/bin:$PATH"

APP=app
OUT=build
rm -rf "$OUT" && mkdir -p "$OUT/res" "$OUT/classes" "$OUT/dex"

echo "• Compiling resources"
"$BT/aapt2" compile --dir "$APP/res" -o "$OUT/res.zip"
"$BT/aapt2" link -o "$OUT/unaligned.apk" -I "$PLATFORM" \
  --manifest "$APP/AndroidManifest.xml" -A "$APP/assets" \
  --min-sdk-version 24 --target-sdk-version 34 \
  --java "$OUT/gen" "$OUT/res.zip"

echo "• Compiling Java"
javac -source 8 -target 8 -Xlint:-options -encoding UTF-8 \
  -classpath "$PLATFORM" -d "$OUT/classes" \
  $(find "$APP/src" "$OUT/gen" -name '*.java')

echo "• Dexing"
"$BT/d8" --release --min-api 24 --lib "$PLATFORM" --output "$OUT/dex" $(find "$OUT/classes" -name '*.class')
(cd "$OUT/dex" && "$JAVA_HOME/bin/jar" uf ../unaligned.apk classes.dex)

echo "• Aligning & signing"
KEYSTORE="${KEYSTORE:-keystore/tasbih.jks}"
if [ ! -f "$KEYSTORE" ]; then
  mkdir -p "$(dirname "$KEYSTORE")"
  keytool -genkeypair -keystore "$KEYSTORE" -alias tasbih -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass tasbih123 -keypass tasbih123 -dname "CN=Tasbih, O=Tasbih, C=EG" >/dev/null 2>&1
fi
"$BT/zipalign" -f -p 4 "$OUT/unaligned.apk" "$OUT/aligned.apk"
"$BT/apksigner" sign --ks "$KEYSTORE" --ks-key-alias tasbih --ks-pass pass:tasbih123 --key-pass pass:tasbih123 \
  --out Tasbih.apk "$OUT/aligned.apk"
"$BT/apksigner" verify Tasbih.apk
echo "✓ Built $(pwd)/Tasbih.apk ($(du -h Tasbih.apk | cut -f1))"

# Keep the website copy in sync with the app
./build-site.sh
