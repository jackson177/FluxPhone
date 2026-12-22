#!/bin/bash
set -eu
cd "$(dirname "$0")"
sdk=${SDK:-../sdk}
bt=$sdk/android-15
export PATH="$bt:$PATH"
rm -rf out
mkdir -p out/{classes,dex,gen}
aapt2 compile --dir res -o out/res.zip
aapt2 link --manifest AndroidManifest.xml -I "$sdk/android.jar" -A assets --java out/gen -o out/app.apk out/res.zip
java -jar "$sdk/ecj.jar" -proc:none -nowarn -source 1.8 -target 1.8 -bootclasspath "$sdk/android.jar" -d out/classes src/*.java $(find out/gen -name '*.java')
rm -f out/classes/java/lang/invoke/LambdaMetafactory.class
java -cp "$sdk/r8.jar" com.android.tools.r8.D8 --min-api 31 --lib "$sdk/android.jar" --output out/dex $(find out/classes -name '*.class')
zip -qj out/app.apk out/dex/classes.dex
zipalign -f 4 out/app.apk out/aligned.apk
apksigner sign --ks "${KEYSTORE:-../sign.jks}" --ks-pass env:KEYPASS --out ../FluxPhone-2.0.apk out/aligned.apk
apksigner verify --verbose ../FluxPhone-2.0.apk
