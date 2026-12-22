# Flux Phone 2.8

Android phone app, package `app.flux.phone`, API 31 and newer.

This tree is an Apktool project recovered from the 2.8 APK (versionCode 19). The code is Smali in `smali/`; edit that and the XML in `res/` to change the app. The original 2.0 Java source is in the Git history (commit 5a6fa4c).

## Build

Needs Java and Apktool 2.11. Put `apktool.jar` in the folder above this one, or set `APKTOOL`.

    ./build.sh
    KEYSTORE=/path/to/key.jks ./build.sh

Signing needs `zipalign` and `apksigner`. Use the original keystore, or the APK will not update an installed copy.

## Root module

After a signed build, `./root-package.sh` makes the Magisk zip for privileged call audio. Test it on a device you can recover.

## Changes since 2.0

See `CHANGELOG.md`.
