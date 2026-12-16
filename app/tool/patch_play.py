# Play 스토어용 AAB 빌드에서만 쓰는 수정 (patch_android.py 다음에 실행)
#  - 앱 고유 이름(applicationId) = com.moacirculation.cmosremote   (한 번 올리면 영원히 고정)
#  - 앱 이름 = CMOS 타이머 리모컨
#  - targetSdk / compileSdk = 36 (Google Play 2026-08-31 이후 새 앱 요구)
#  - 업로드 키(android/key.properties)로 릴리스 서명
import re
import sys

APP_ID = "com.moacirculation.cmosremote"
LABEL = "CMOS 타이머 리모컨"
SDK = 36

m = "android/app/src/main/AndroidManifest.xml"
s = open(m, encoding="utf-8").read()
s, n = re.subn(r'android:label="[^"]*"', 'android:label="%s"' % LABEL, s, count=1)
if n == 0:
    sys.exit(m + ": android:label 을 찾지 못함")
open(m, "w", encoding="utf-8").write(s)
print("앱 이름:", LABEL)

g = "android/app/build.gradle.kts"
try:
    t = open(g, encoding="utf-8").read()
except FileNotFoundError:
    sys.exit(g + " 이 없음 (Flutter 가 build.gradle.kts 를 만들지 않음)")

t, n = re.subn(r'applicationId\s*=\s*"[^"]*"', 'applicationId = "%s"' % APP_ID, t, count=1)
if n == 0:
    sys.exit(g + ": applicationId 를 찾지 못함")
t = re.sub(r'targetSdk\s*=\s*[^\n]+', 'targetSdk = %d' % SDK, t, count=1)
t = re.sub(r'compileSdk\s*=\s*[^\n]+', 'compileSdk = %d' % SDK, t, count=1)

imports = "import java.io.FileInputStream\nimport java.util.Properties\n\n"
loadkp = '''
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}
'''
if "keystoreProperties" not in t:
    # kts: import 는 맨 위, 변수는 plugins { } 블록 뒤에만 올 수 있음
    pm = re.search(r"^plugins\s*\{.*?^\}\s*$", t, re.M | re.S)
    if not pm:
        sys.exit(g + ": plugins { } 블록을 찾지 못함")
    t = imports + t[: pm.end()] + "\n" + loadkp + t[pm.end():]
    sc = '''
    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = file(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
        }
    }
'''
    mm = re.search(r"^android\s*\{", t, re.M)
    if not mm:
        sys.exit(g + ": android { 블록을 찾지 못함")
    t = t[: mm.end()] + sc + t[mm.end():]
    t, n = re.subn(r'signingConfig\s*=\s*signingConfigs\.getByName\("debug"\)',
                   'signingConfig = signingConfigs.getByName("release")', t)
    if n == 0:
        sys.exit(g + ": release 의 signingConfig 를 찾지 못함")
open(g, "w", encoding="utf-8").write(t)
print("applicationId:", APP_ID, "/ SDK", SDK, "/ 업로드 키 서명")
