#!/usr/bin/env bash
set -euxo pipefail
mkdir -p build/classes build/dex
sdk="${ANDROID_HOME:?}"
bt="$sdk/build-tools/35.0.0"
jar="$sdk/platforms/android-35/android.jar"
"$bt/aapt2" link -o build/base.apk --manifest android/AndroidManifest.xml -I "$jar"
javac --release 8 -classpath "$jar" -d build/classes android/MainActivity.java
"$bt/d8" --lib "$jar" --output build/dex build/classes/dev/sorenqa/fixture/MainActivity.class
(cd build/dex && zip -q ../base.apk classes.dex)
"$bt/zipalign" -f 4 build/base.apk build/aligned.apk
keytool -genkeypair -keystore build/fixture.jks -storepass fixturepass -keypass fixturepass -alias fixture -keyalg RSA -keysize 2048 -validity 30 -dname "CN=Public QA Fixture"
"$bt/apksigner" sign --ks build/fixture.jks --ks-pass pass:fixturepass --key-pass pass:fixturepass --out build/fixture.apk build/aligned.apk
