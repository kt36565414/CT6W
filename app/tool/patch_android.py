# GitHub 자동 빌드에서 "flutter create" 가 만든 안드로이드 파일을 고칩니다.
#  - 블루투스 권한 추가
#  - 앱 이름 "CT6W 리모컨"
import re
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

s, n = re.subn(r'android:label="[^"]*"', 'android:label="CT6W 리모컨"', s, count=1)
if n == 0:
    sys.exit("AndroidManifest.xml: android:label 을 찾지 못함")

open(path, "w", encoding="utf-8").write(s)
print("AndroidManifest.xml 수정 완료")
