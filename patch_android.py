# GitHub 자동 빌드에서 "flutter create" 가 만든 안드로이드 파일을 고칩니다.
#  - 블루투스 권한 추가
#  - 앱 이름 "CMOS 리모콘"
#  - 앱 아이콘: app/icon/res 의 파일을 안드로이드 res 폴더에 덮어씀 (F3 아이콘)
import os
import re
import shutil
import sys

path = "android/app/src/main/AndroidManifest.xml"
s = open(path, encoding="utf-8").read()

perms = """
    <!-- CT6W: BLE 권한 -->
    <uses-permission android:name="android.permission.BLUETOOTH_SCAN" android:usesPermissionFlags="neverForLocation" />
    <uses-permission android:name="android.permission.BLUETOOTH_CONNECT" />
    <uses-permission android:name="android.permission.BLUETOOTH" android:maxSdkVersion="30" />
    <uses-permission android:name="android.permission.BLUETOOTH_ADMIN" android:maxSdkVersion="30" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" android:maxSdkVersion="28" />
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" android:maxSdkVersion="30" />
    <uses-feature android:name="android.hardware.bluetooth_le" android:required="true" />
"""

if "BLUETOOTH_SCAN" not in s:
    m = re.search(r"<manifest[^>]*>", s)
    if not m:
        sys.exit("AndroidManifest.xml: <manifest> 태그를 찾지 못함")
    s = s[: m.end()] + perms + s[m.end():]

s, n = re.subn(r'android:label="[^"]*"', 'android:label="CMOS 리모콘"', s, count=1)
if n == 0:
    sys.exit("AndroidManifest.xml: android:label 을 찾지 못함")

if 'android:icon="@mipmap/ic_launcher"' not in s:
    s, n = re.subn(r'android:icon="[^"]*"', 'android:icon="@mipmap/ic_launcher"', s, count=1)

open(path, "w", encoding="utf-8").write(s)
print("AndroidManifest.xml 수정 완료")

# 아이콘 복사
src = "icon/res"
dst = "android/app/src/main/res"
if os.path.isdir(src):
    n = 0
    for root, _, files in os.walk(src):
        rel = os.path.relpath(root, src)
        os.makedirs(os.path.join(dst, rel), exist_ok=True)
        for f in files:
            shutil.copyfile(os.path.join(root, f), os.path.join(dst, rel, f))
            n += 1
    print(f"앱 아이콘 {n}개 파일 복사 완료")
else:
    print("icon/res 폴더가 없어 기본 아이콘 사용")

# F26: 릴리스 빌드의 lint 검사 끄기 (새 플러그인에서 lint 가 멈춰 빌드가 실패한 일 - Android APK #36)
for g in ("android/app/build.gradle.kts", "android/app/build.gradle"):
    if not os.path.exists(g):
        continue
    t = open(g, encoding="utf-8").read()
    if "checkReleaseBuilds" not in t:
        if g.endswith(".kts"):
            blk = "\n    lint {\n        checkReleaseBuilds = false\n        abortOnError = false\n    }\n"
        else:
            blk = "\n    lint {\n        checkReleaseBuilds false\n        abortOnError false\n    }\n"
        m = re.search(r"^android\s*\{", t, re.M)
        if not m:
            sys.exit(g + ": android { 블록을 찾지 못함")
        t = t[: m.end()] + blk + t[m.end():]
        open(g, "w", encoding="utf-8").write(t)
        print(g + ": lint 검사 끔 (릴리스)")
