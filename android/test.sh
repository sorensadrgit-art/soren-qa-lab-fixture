#!/usr/bin/env bash
set -euxo pipefail
mkdir -p artifacts
adb install -r build/fixture.apk
adb shell am start -W -n dev.sorenqa.fixture/.MainActivity
adb shell uiautomator dump /sdcard/qa-before.xml
adb pull /sdcard/qa-before.xml artifacts/before.xml
read -r x y < <(python3 - <<'PY'
import xml.etree.ElementTree as ET,re
n=list(ET.parse('artifacts/before.xml').iter('node'))
assert any(x.get('text')=='Count: 0' for x in n)
b=next(x for x in n if x.get('text','').lower()=='increment')
a=list(map(int,re.findall(r'\d+',b.get('bounds'))))
print((a[0]+a[2])//2,(a[1]+a[3])//2)
PY
)
adb shell input tap "$x" "$y"
adb shell uiautomator dump /sdcard/qa-after.xml
adb pull /sdcard/qa-after.xml artifacts/after.xml
python3 - <<'PY'
import xml.etree.ElementTree as ET
assert any(x.get('text')=='Count: 1' for x in ET.parse('artifacts/after.xml').iter('node')), 'Native tap did not update count'
print('Native Android interaction verified')
PY
adb exec-out screencap -p > artifacts/screenshot.png
adb shell getprop ro.build.version.release > artifacts/android-version.txt
