#!/bin/bash
# ./build.sh                          unsigned APK
# KEYSTORE=/path/key.jks ./build.sh   aligned and signed APK
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
java -jar "${APKTOOL:-../apktool.jar}" b . -o "$out/unsigned.apk"
rm -rf build
if [ -z "${KEYSTORE:-}" ]; then
  cp "$out/unsigned.apk" ../FluxPhone-2.8-unsigned.apk
else
  zipalign -f 4 "$out/unsigned.apk" "$out/aligned.apk"
  apksigner sign --ks "$KEYSTORE" --out ../FluxPhone-2.8.apk "$out/aligned.apk"
  apksigner verify ../FluxPhone-2.8.apk
fi
