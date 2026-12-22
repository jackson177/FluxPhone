#!/bin/bash
set -eu
cd "$(dirname "$0")"
mkdir -p out/module/system/priv-app/FluxPhone
cp -R root/. out/module/
cp ../FluxPhone-2.0.apk out/module/system/priv-app/FluxPhone/FluxPhone.apk
(cd out/module && zip -qr ../../../FluxPhone-2.0-Root.zip module.prop system)
