// F39 (2026-12-15): 부저 소리 '체육관용 크게' - 큰 소리 종소리·팡파르 파일 + 합성음 키우기
// F38 (2026-12-15): Z25GR 버튼 이름을 고객 설명서(Ver 11.27)와 같게 A·B·C·M·S·OK·R 로 통일
// F37 (2026-12-15): Z25GR '00.00 (M+S)' 버튼 = 설정 중 숫자 지우기 (코드 08, 펌웨어 V31~)
// F36 (2026-12-15): Z25GR 4자리 숫자맞추기 게임타이머 (Z25G-, 모델 12, 펌웨어 V23). 게임 버튼(출발값·목표값·C·M·S, 길게),
//   숫자 색 빨강/흰색/초록, 성공하면 팡파르 + 화면 금색 깜박임, 휴대폰 소리 기본 켬. 모델 고르기 목록은 모델 이름을 크게 표시.
// F27 (2026-12-12): 부저 소리 설정에 '본체 부저 끄기' (핑 0xFD, CT23AC R10~).
// F26 (2026-12-12): 부저 소리를 휴대폰으로 (AA 12 01 cn sum, CT23AC R8~). 리모컨 설정 -> 부저 소리 (휴대폰)
//   종류마다 본체 소리 / 종소리 / 축하 멜로디 / 휴대폰 파일 / 끔. 블루투스 스피커로도 나옴 (lib/sound.dart)
// F35 (2026-12-12): 블루투스 스피커 깨어 있게(무음 계속 재생, 소리 앞부분 잘림 방지), 받은 소리 표시. 휴대폰 파일 '한 번 / 횟수만큼' (3초 이하만 반복, 0.2초 간격, 최대 10초, 새 소리 오면 멈춤).
// F34 (2026-12-12): 복싱 종을 본체 부저처럼 횟수대로 또렷하게 (0.3초 간격).
// F33 (2026-12-12): 본체 부저 끄기를 끌 때 FC 보냄 (CT23AC R11~).
// F32 (2026-12-12): 축하 팡파르 앞에 도입 1초 추가 (assets/snd/fanfare_party3.mp3).
// F31 (2026-12-12): 축하 팡파르 재배치 - 본곡부터 (assets/snd/fanfare_party2.mp3).
// F30 (2026-12-12): 축하 팡파르를 흥겨운 곡으로 바꿈 (assets/snd/fanfare_party.mp3).
// F29 (2026-12-12): 종소리 = 실제 복싱 벨 녹음, '축하 팡파르(길게)' 추가 (assets/snd).
// F28 (2026-12-12): 모드(F1~F12, F0, 시계) 버튼도 '화면 위로 띄우기' (끌어서 이동, ✕ 로 닫기).
// F25 (2026-12-11): 기타 기능을 화면 위 떠 있는 창으로 열기 (끌어서 위치 이동, ✕ 로 닫기)
// F24 (2026-12-11): ZCT8R R14 오른쪽 콜론만 켜지는 화면 (바이트 6 bit1)
// F23 (2026-12-10): CT23AC LA3 버튼 추가 (IR 0x05). CT23AC 는 LAP1/LAP2/LAP3 대신 LA1/LA2/LA3 로 표시
// F22 (2026-12-10): CT23AC 4자리 (CT23-, 모델 11) 추가. CT15R 과 같은 기판·버튼 코드, 화면 b5 b4 : b3 b2
// F21 (2026-12-09): 모든 제품에 새 배치 (시작/리셋 -> 설정판 -> 숫자 -> 모드 -> 기타 기능) 적용
// F20 (2026-12-07): 맨 위 제목도 괄호 부분을 숨김 (예: 6자리타이머(CT-6D) -> 6자리타이머)
// F19 (2026-12-07): 모델 고르기·타이머 고르기 목록에서 제목의 괄호 부분 (CT-6D) 등을 숨김 (구매자용)
// F18 (2026-12-07): ESP32 B16 통합판 대응 - 리모컨 설정 '모델(제품) 바꾸기' (AA 11 01 n), 연결 직후 모델 묻기 (AA 11 00)로
//   화면 자동 선택, 모델 미설정 모듈 BTRM-xxx 도 목록에 나오고 연결하면 모델 고르기 창이 뜸.
// F17 (2026-12-07): ZCT8R 6자리 대형타이머 추가 - ZC8R-xxx (ESP32 B15, 펌웨어 R05), 9016 과 같은 화면 바이트·버튼.
// F16 (2026-12-06): 새 배치(설정판 위, 숫자 펼침, 모드 아래)를 9016R/9016W 에도 적용. 모드에 F10~F12·F0,
//     기타 기능에 SU·SD·＋·－·LAP 등 (그 기종에 있는 버튼만).
// F15 (2026-12-06): SKOC-9016 6자리 타이머 추가 - SK6R-xxx (9016R 빨강) / SK6W-xxx (9016W 흰색), ESP32 B14, 펌웨어 R12.
//     화면 = 왼쪽부터 b1 b0 : b3 b2 : b5 b4 (CT-4D 와 같은 세그먼트), 버튼 = CT-4D 와 같은 리모컨(00 BF).
// F14 (2026-12-06): ZC6D 화면 배치 변경 (사용자 Canva 시안) - 설정 버튼을 화면 바로 아래로,
//     숫자 입력 펼침, 모드는 아래로, POWER 는 설정판, 기타 기능에 시계 맞추기. 다른 기종은 그대로.
// F13 (2026-12-05): ZCT3R6 6자리 타이머 추가 - 기기 이름 ZC6D-xxx (ESP32 B13), 펌웨어 ZCT3R6 V25.
//     화면 = TC5020 48채널 6바이트 (왼쪽부터 b5 b4 : b3 b2 : b1 b0), 버튼 = ZCT3R6 리모컨(0A 0B) 코드.
// F12 (2026-12-04): ZH65 양면시계 색 구분 - ZH4W-xxx = ZH65DW 흰색, ZH4R-xxx = ZH65DR 빨강
//     (예전 ZH4D- 는 ZH65DW 로 봄).
// F11 (2026-12-04): ZH65DW 4자리 양면시계 추가 - 기기 이름 ZH4D-xxx (ESP32 B11), 펌웨어 C17.
//     화면 z0 표시등, z1 콜론(위/아래), z2..z5 숫자 (ZH65 세그먼트 비트). 버튼 = CT-4D 코드.
// F10 (2026-12-04): ZT-4D(ZT3AC R08) RGB 색 표시 - 화면 패킷 n=8 (b6 시색, b7 분색, 1~7)
//     시 2자리 = 시색, 분 2자리·콜론·PM = 분색.
// F9 (2026-12-04): CT-4D(CT6W) 는 실제 제품처럼 숫자를 흰색으로 (ZT3AC 는 RGB, 기본 빨강).
// F8 (2026-12-03): ZT8AC 추가 - 기기 이름 ZT8D-xxx (ESP32 B9) -> 4자리타이머(ZT8AC), 펌웨어 ZT8AC R93.
//     화면 = LED 48채널 (숫자 b4 b5 : b2 b3), 버튼 = CT-6D 코드 + F12 52, LAP1 23, LAP2 41.
// F7 (2026-12-02): ZT 4자리 계열 추가 - 기기 이름 ZT4D-xxx (ESP32 B8) -> 4자리타이머(ZT-4D),
//     ZT3AC · ZH65C 공용 (펌웨어 ZT3AC R07). 숫자·버튼은 CT-4D 와 같고 표시 LED 자리만 다름.
// 타이머 리모컨 Flutter 앱 F6 (2026-12-01) - 웹 앱 A9 + 근처 자동 연결, ESP32 B7 과 함께
//   F6: 연결 잠금(비밀번호) · 타이머 이름 · 길게 누르기 반복 · 큰 화면 · 프리셋 이름(F5~F9 길게)
//       · 근처 오면 자동 연결(앱이 켜져 있는 동안) · 다른 타이머로 바꾸기
//   F5: 맨 아래 안내문에 공용 모델 표시 (CT-6D: CT15R · CT23C · CT5C · CT5GL · FPCT5R 공용)
//   F4: 이름 정리. 4자리 계열 CT-4D (기기 CT4D-xxx, 예전 CT6W-), 6자리 계열 CT-6D (기기 CT6D-xxx, 예전 CT15R-)
//       CT-6D = CT15R·CT23C·CT5C·CT5GL·FPCT5R 공용 (펌웨어 R32)
//   F3: CT6W(4자리) / CT15R(6자리) 자동 구분. 기기 이름 CT15R-xxxx 면 6자리 화면과 CT15R 키 코드.
//   F2: F1 빌드 오류 수정
//
// 휴대폰 <-(BLE, Nordic UART)-> ESP32-C3 (B4/B5) <-(UART 9600)-> CT6W (R10) / CT15R (R32)
// CT15R : 왼쪽부터 b5 b4 : b3 b2 : b1 b0 (시 분 초)
//         T 자리(b5 b3 b1) c=0 d=1 e=2 b=3 a=4 f=5 g=6 / U 자리(b4 b2 b0) b=1 a=2 f=3 g=4 c=5 d=6 e=7
//         b5.7=PM  b4.0=F4  b3.7=콜론  b2.0=RTIM  b1.7=F3(READY)  b0.0=MUTE
// CT6W 설명 (아래 그대로):
//   보내기 : AA 0C [IR 리모컨 코드] [0C+코드]      핑 = AA 0C FE 0A
//            AA 09 20 년 월 일 요일 시 분 초 합계   (휴대폰 시각으로 맞추기)
//   받기   : AA 0D 06 [순번] b0..b5 [합계]          LED 로 보낸 6바이트 그대로
//   화면   : 왼쪽부터 b1 b0 : b3 b2
//            세그먼트 bit5=a bit6=b bit0=c bit1=d bit2=e bit4=f bit3=g
//            bit7 : b0 = ':' 위 점(LD5), b3 = ':' 아래 점(LD2),
//                   b5 = F3(LD4), b1 = F4(LD1), b4 = 블루투스(LD6)

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_ble/universal_ble.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'sound.dart';

const kNus = '6e400001-b5a3-f393-e0a9-e50e24dcca9e';
const kRx = '6e400002-b5a3-f393-e0a9-e50e24dcca9e'; // 휴대폰 -> 시계 (쓰기)
const kTx = '6e400003-b5a3-f393-e0a9-e50e24dcca9e'; // 시계 -> 휴대폰 (알림)
const kPrefixes = ['CT4D', 'CT6D', 'CT6W', 'CT15R', 'ZT4D', 'ZT8D', 'ZH4D', 'ZH4W', 'ZH4R', 'ZC6D', 'SK6R', 'SK6W', 'ZC8R', 'CT23', 'Z25G', 'BTRM'];
const kAppVersion = 'F39';
const kRepeat = {'up', 'down', 'left', 'right', 'plus', 'minus', 'su', 'sd'};
const kPreset = {'F5', 'F6', 'F7', 'F8', 'F9'};

// ---------------------------------------------------------------- 제품 프로필
// seg: 자리마다 [a,b,c,d,e,f,g] 비트 번호.  keys: 버튼 -> IR 코드 (null = 버튼 숨김)
const _c6 = [5, 6, 0, 1, 2, 4, 3];
const _zs = [1, 2, 4, 5, 6, 0, 3]; // F11: ZH65DW a b c d e f g
const _za = [1, 0, 6, 5, 4, 2, 3]; // F13: ZCT3R6 b5 b3 b1 자리
const _zb = [4, 3, 2, 1, 0, 5, 6]; // F13: ZCT3R6 b4 b2 b0 자리
const _tt = [4, 3, 0, 1, 2, 5, 6];
const _uu = [2, 1, 5, 6, 7, 3, 4];

// F36: Z25GR 숫자 색 (r 빨강, w 흰색, g 초록) - 앱에 저장
String gZ25Col = 'r';
const Map<String, (String, Color, Color)> kZ25Col = {
  'r': ('빨강', Color(0xFFFF2A1A), Color(0xFF241010)),
  'w': ('흰색', Color(0xFFF4F6FA), Color(0xFF1C1D20)),
  'g': ('초록', Color(0xFF2BDC4C), Color(0xFF0E2213)),
};

class Prof {
  const Prof(this.name, this.w, this.xs, this.order, this.seg, this.colons, this.leds, this.keys, this.time,
      {this.labels = const {}, this.game = false});
  final Map<String, (String, String?)> labels; // F36: 제품별 버튼 이름 (이름, 작은 글씨)
  final bool game; // F36: Z25GR 게임타이머 (숫자 색 고르기, 성공 깜박임)
  final String name;
  final double w;
  final List<double> xs;
  final List<int> order;
  final List<List<int>> seg;
  final List<(double, double, int, int)> colons; // x, y, 바이트, 마스크
  final List<(String, int, int)> leds; // 이름, 바이트(-1 = 앱 연결 상태), 마스크
  final Map<String, int?> keys;
  final bool time;
  bool get rgb => name == 'ZT4D'; // F10: ZT3AC RGB 색상 보드
  bool get lz => true; // F21: 모든 제품 새 배치 (F14 ZCT3R6 에서 시작)
  bool get white => name == 'CT4D' || name == 'ZH4W' || name == 'SK6W'; // CT6W 흰색 LED (ZT3AC 는 RGB, 기본 빨강)
  Color get dig => game ? kZ25Col[gZ25Col]!.$2 : white ? const Color(0xFFF4F6FA) : cLed;
  Color get digOff => game ? kZ25Col[gZ25Col]!.$3 : white ? const Color(0xFF1C1D20) : cLedOff;
  String get title => name == 'Z25G' ? '게임타이머(Z25GR)' : name == 'CT23' ? '4자리타이머(CT23AC)' : name == 'ZC8R' ? '6자리 대형타이머(ZCT8R)' : name == 'SK6R' ? '6자리타이머(9016R)' : name == 'SK6W' ? '6자리타이머(9016W)' : name == 'ZC6D' ? '6자리타이머(ZCT3R6)' : name == 'CT6D' ? '6자리타이머(CT-6D)' : name == 'ZT4D'
          ? '4자리타이머(ZT-4D)'
          : name == 'ZT8D'
              ? '4자리타이머(ZT8AC)'
              : name == 'ZH4W'
                  ? '4자리 양면시계(ZH65DW)'
                  : name == 'ZH4R' ? '4자리 양면시계(ZH65DR)' : '4자리타이머(CT-4D)';
  String get models => name == 'Z25G' ? 'Z25GR · GR 빨강 · GW 흰색 · GG 초록 ' : name == 'CT23' ? 'CT23AC ' : name == 'ZC8R' ? 'ZCT8R 대형 ' : name == 'SK6R' ? 'SKOC-9016 · 9016R 빨강 ' : name == 'SK6W' ? 'SKOC-9016 · 9016W 흰색 ' : name == 'ZC6D' ? 'ZCT3R6 ' : name == 'CT6D'
      ? 'CT15R · CT23C · CT5C · CT5GL · FPCT5R 공용 '
      : name == 'ZT4D' ? 'ZT3AC · ZH65C 공용 ' : name == 'ZT8D' ? 'ZT8AC ' : name == 'ZH4W' ? 'ZH65DW · 흰색 ' : name == 'ZH4R' ? 'ZH65DR · 빨강 ' : '';
}

const pCT4D = Prof('CT4D', 300.0, [8.0, 72.0, 170.0, 234.0], [1, 0, 3, 2], [_c6, _c6, _c6, _c6],
    [(150.0, 40.0, 0, 0x80), (146.0, 76.0, 3, 0x80)], [('F3', 5, 0x80), ('F4', 1, 0x80), ('BT', 4, 0x80)], {
  'ok': 0x10, 'rst': 0x01, 'F1': 0x41, 'F2': 0x42, 'F3': 0x47, 'F4': 0x5B, 'F5': 0x54, 'F6': 0x55,
  'F7': 0x56, 'F8': 0x57, 'F9': 0x50, 'F10': 0x51, 'F11': 0x52, 'F12': 0x53, 'F0': 0x0D, 'clk': 0x43,
  'set': 0x16, 'shift': 0x44, 'up': 0x13, 'left': 0x11, 'right': 0x12, 'down': 0x14,
  'exit': 0x15, 'mute': 0x0C, 'al': 0x4C,
  'n1': 0x02, 'n2': 0x03, 'n3': 0x04, 'n4': 0x05, 'n5': 0x06, 'n6': 0x07, 'n7': 0x08, 'n8': 0x09, 'n9': 0x0A, 'n0': 0x0B,
  'su': 0x48, 'sd': 0x49, 'plus': 0x4A, 'minus': 0x4B, 'lap': 0x40, 'lap1': 0x4E, 'lap2': 0x4F, 'reca': 0x0F, 'pwr': 0x00,
}, true);

// F15: SKOC-9016 6자리 (콜론 b2.7, PM b3.7, READY b5.7, 반복 b1.7, MUTE b0.7, BT b4.7)
final pSK6R = Prof('SK6R', 440.0, [8.0, 72.0, 166.0, 230.0, 324.0, 388.0], [1, 0, 3, 2, 5, 4], [_c6, _c6, _c6, _c6, _c6, _c6],
    [(150.0, 40.0, 2, 0x80), (146.0, 76.0, 2, 0x80), (308.0, 40.0, 2, 0x80), (304.0, 76.0, 2, 0x80)],
    [('PM', 3, 0x80), ('READY', 5, 0x80), ('반복', 1, 0x80), ('MUTE', 0, 0x80), ('BT', 4, 0x80)], pCT4D.keys, true);
final pSK6W = Prof('SK6W', pSK6R.w, pSK6R.xs, pSK6R.order, pSK6R.seg, pSK6R.colons, pSK6R.leds, pCT4D.keys, true);
// F17: ZCT8R = 9016 과 같은 바이트 (펌웨어가 9016 순서로 보냄)
final pZC8R = Prof('ZC8R', pSK6R.w, pSK6R.xs, pSK6R.order, pSK6R.seg,
    [(150.0, 40.0, 2, 0x80), (146.0, 76.0, 2, 0x80), (308.0, 40.0, 6, 0x02), (304.0, 76.0, 6, 0x02)], // F24: 오른쪽 = R14 바이트 6
    pSK6R.leds, pCT4D.keys, true);

// F11: ZH65DW 4자리 양면시계 (실제 출력 6바이트, 회전 전)
const pZH4W = Prof('ZH4W', 300.0, [8.0, 72.0, 170.0, 234.0], [2, 3, 4, 5], [_zs, _zs, _zs, _zs],
    [(150.0, 40.0, 1, 0x80), (146.0, 76.0, 1, 0x40)],
    [('AM', 0, 0x01), ('PM', 0, 0x02), ('정시', 0, 0x20), ('알람', 0, 0x10), ('GPS', 0, 0x08), ('RTIM', 0, 0x04), ('BT', -1, 0)], {
  'ok': 0x10, 'rst': 0x01, 'F1': 0x41, 'F2': 0x42, 'F3': 0x47, 'F4': 0x5B, 'F5': 0x54, 'F6': 0x55,
  'F7': 0x56, 'F8': 0x57, 'F9': 0x50, 'F10': 0x51, 'F11': 0x52, 'F12': 0x53, 'F0': 0x0D, 'clk': 0x43,
  'set': 0x16, 'shift': 0x44, 'up': 0x13, 'left': 0x11, 'right': 0x12, 'down': 0x14,
  'exit': 0x15, 'mute': 0x0C, 'al': 0x4C,
  'n1': 0x02, 'n2': 0x03, 'n3': 0x04, 'n4': 0x05, 'n5': 0x06, 'n6': 0x07, 'n7': 0x08, 'n8': 0x09, 'n9': 0x0A, 'n0': 0x0B,
  'su': 0x48, 'sd': 0x49, 'plus': 0x4A, 'minus': 0x4B, 'lap': 0x40, 'lap1': 0x4E, 'lap2': 0x4F, 'reca': 0x0F, 'pwr': 0x00,
}, true);
const pZH4R = Prof('ZH4R', 300.0, [8.0, 72.0, 170.0, 234.0], [2, 3, 4, 5], [_zs, _zs, _zs, _zs],
    [(150.0, 40.0, 1, 0x80), (146.0, 76.0, 1, 0x40)],
    [('AM', 0, 0x01), ('PM', 0, 0x02), ('정시', 0, 0x20), ('알람', 0, 0x10), ('GPS', 0, 0x08), ('RTIM', 0, 0x04), ('BT', -1, 0)], {
  'ok': 0x10, 'rst': 0x01, 'F1': 0x41, 'F2': 0x42, 'F3': 0x47, 'F4': 0x5B, 'F5': 0x54, 'F6': 0x55,
  'F7': 0x56, 'F8': 0x57, 'F9': 0x50, 'F10': 0x51, 'F11': 0x52, 'F12': 0x53, 'F0': 0x0D, 'clk': 0x43,
  'set': 0x16, 'shift': 0x44, 'up': 0x13, 'left': 0x11, 'right': 0x12, 'down': 0x14,
  'exit': 0x15, 'mute': 0x0C, 'al': 0x4C,
  'n1': 0x02, 'n2': 0x03, 'n3': 0x04, 'n4': 0x05, 'n5': 0x06, 'n6': 0x07, 'n7': 0x08, 'n8': 0x09, 'n9': 0x0A, 'n0': 0x0B,
  'su': 0x48, 'sd': 0x49, 'plus': 0x4A, 'minus': 0x4B, 'lap': 0x40, 'lap1': 0x4E, 'lap2': 0x4F, 'reca': 0x0F, 'pwr': 0x00,
}, true);

// F7: ZT3AC · ZH65C (콜론 b2.7, MUTE b0.7, AM/F4 b1.7, PM b3.7, READY b5.7, 동기 LD7 b4.7)
const pZT4D = Prof('ZT4D', 300.0, [8.0, 72.0, 170.0, 234.0], [1, 0, 3, 2], [_c6, _c6, _c6, _c6],
    [(150.0, 40.0, 2, 0x80), (146.0, 76.0, 2, 0x80)],
    [('MUTE', 0, 0x80), ('AM/F4', 1, 0x80), ('PM', 3, 0x80), ('READY', 5, 0x80), ('BT', 4, 0x80)], {
  'ok': 0x10, 'rst': 0x01, 'F1': 0x41, 'F2': 0x42, 'F3': 0x47, 'F4': 0x5B, 'F5': 0x54, 'F6': 0x55,
  'F7': 0x56, 'F8': 0x57, 'F9': 0x50, 'F10': 0x51, 'F11': 0x52, 'F12': 0x53, 'F0': 0x0D, 'clk': 0x43,
  'set': 0x16, 'shift': 0x44, 'up': 0x13, 'left': 0x11, 'right': 0x12, 'down': 0x14,
  'exit': 0x15, 'mute': 0x0C, 'al': 0x4C,
  'n1': 0x02, 'n2': 0x03, 'n3': 0x04, 'n4': 0x05, 'n5': 0x06, 'n6': 0x07, 'n7': 0x08, 'n8': 0x09, 'n9': 0x0A, 'n0': 0x0B,
  'su': 0x48, 'sd': 0x49, 'plus': 0x4A, 'minus': 0x4B, 'lap': 0x40, 'lap1': 0x4E, 'lap2': 0x4F, 'reca': 0x0F, 'pwr': 0x00,
}, true);

const pCT6D = Prof('CT6D', 440.0, [8.0, 72.0, 166.0, 230.0, 324.0, 388.0], [5, 4, 3, 2, 1, 0], [_tt, _uu, _tt, _uu, _tt, _uu],
    [(150.0, 40.0, 3, 0x80), (146.0, 76.0, 3, 0x80), (308.0, 40.0, 3, 0x80), (304.0, 76.0, 3, 0x80)],
    [('PM', 5, 0x80), ('F3', 1, 0x80), ('F4', 4, 0x01), ('MUTE', 0, 0x01), ('RTIM', 2, 0x01), ('BT', -1, 0)], {
  'ok': 0x02, 'rst': 0x00, 'F1': 0x47, 'F2': 0x1A, 'F3': 0x46, 'F4': 0x16, 'F5': 0x5A, 'F6': 0x4B,
  'F7': 0x4C, 'F8': 0x4E, 'F9': 0x4F, 'F10': 0x50, 'F11': 0x51, 'F12': null, 'F0': 0x0F, 'clk': 0x0B,
  'set': 0x0D, 'shift': 0x15, 'up': 0x0A, 'left': 0x48, 'right': 0x49, 'down': 0x08,
  'exit': 0x14, 'mute': 0x53, 'al': 0x22,
  'n1': 0x07, 'n2': 0x09, 'n3': 0x1D, 'n4': 0x1F, 'n5': 0x19, 'n6': 0x1B, 'n7': 0x11, 'n8': 0x17, 'n9': 0x5D, 'n0': 0x4D,
  'su': 0x04, 'sd': 0x03, 'plus': 0x0E, 'minus': 0x0C, 'lap': 0x10, 'lap1': null, 'lap2': null, 'reca': 0x44, 'pwr': 0x13,
}, true);

// F8: ZT8AC (LED 48채널: 콜론 b2.7, AM b4.7, PM b5.7, READY b1.5, 부저 b1.4, 반복 b1.2, GPS/RTIM b1.3)
const pZT8D = Prof('ZT8D', 300.0, [8.0, 72.0, 170.0, 234.0], [4, 5, 2, 3], [_c6, _c6, _c6, _c6],
    [(150.0, 40.0, 2, 0x80), (146.0, 76.0, 2, 0x80)],
    [('AM', 4, 0x80), ('PM', 5, 0x80), ('READY', 1, 0x20), ('부저', 1, 0x10), ('반복', 1, 0x04), ('GPS', 1, 0x08), ('BT', -1, 0)], {
  'ok': 0x02, 'rst': 0x00, 'F1': 0x47, 'F2': 0x1A, 'F3': 0x46, 'F4': 0x16, 'F5': 0x5A, 'F6': 0x4B,
  'F7': 0x4C, 'F8': 0x4E, 'F9': 0x4F, 'F10': 0x50, 'F11': 0x51, 'F12': 0x52, 'F0': 0x0F, 'clk': 0x0B,
  'set': 0x0D, 'shift': 0x15, 'up': 0x0A, 'left': 0x48, 'right': 0x49, 'down': 0x08,
  'exit': 0x14, 'mute': 0x53, 'al': 0x22,
  'n1': 0x07, 'n2': 0x09, 'n3': 0x1D, 'n4': 0x1F, 'n5': 0x19, 'n6': 0x1B, 'n7': 0x11, 'n8': 0x17, 'n9': 0x5D, 'n0': 0x4D,
  'su': 0x04, 'sd': 0x03, 'plus': 0x0E, 'minus': 0x0C, 'lap': 0x10, 'lap1': 0x23, 'lap2': 0x41, 'reca': 0x44, 'pwr': 0x13,
}, true); // 시각 맞추기 = AA 09 (R93)

// F22: CT23AC 4자리 (CT15R 기판: 숫자 b5 b4 : b3 b2, PM b5.7, 반복 b4.0, 콜론 b3.7, RTIM b2.0, READY b1.7, MUTE b0.0)
final pCT23 = Prof('CT23', 300.0, [8.0, 72.0, 170.0, 234.0], [5, 4, 3, 2], [_tt, _uu, _tt, _uu],
    [(150.0, 40.0, 3, 0x80), (146.0, 76.0, 3, 0x80)],
    [('PM', 5, 0x80), ('READY', 1, 0x80), ('반복', 4, 0x01), ('MUTE', 0, 0x01), ('RTIM', 2, 0x01), ('BT', -1, 0)],
    {...pCT6D.keys, 'F12': 0x52, 'lap1': 0x23, 'lap2': 0x41, 'lap3': 0x05}, true); // F12 숫자 게임, LA1/LA2/LA3

// F13: ZCT3R6 (콜론 b3.7, PM b4.7, READY b1.7, 반복 b5.7, MUTE b0.7, RTIM b2.7)
const pZC6D = Prof('ZC6D', 440.0, [8.0, 72.0, 166.0, 230.0, 324.0, 388.0], [5, 4, 3, 2, 1, 0], [_za, _zb, _za, _zb, _za, _zb],
    [(150.0, 40.0, 3, 0x80), (146.0, 76.0, 3, 0x80), (308.0, 40.0, 3, 0x80), (304.0, 76.0, 3, 0x80)],
    [('PM', 4, 0x80), ('READY', 1, 0x80), ('반복', 5, 0x80), ('MUTE', 0, 0x80), ('RTIM', 2, 0x80), ('BT', -1, 0)], {
  'ok': 0x0D, 'rst': 0x38, 'F1': 0x1F, 'F2': 0x17, 'F3': 0x16, 'F4': 0x0B, 'F5': 0x27, 'F6': 0x26,
  'F7': 0x1E, 'F8': 0x0E, 'F9': 0x2D, 'F10': null, 'F11': null, 'F12': null, 'F0': null, 'clk': 0x2B,
  'set': 0x2C, 'shift': 0x12, 'up': 0x20, 'left': 0x11, 'right': 0x10, 'down': 0x21,
  'exit': 0x13, 'mute': 0x00, 'al': 0x29,
  'n1': 0x01, 'n2': 0x02, 'n3': 0x03, 'n4': 0x04, 'n5': 0x05, 'n6': 0x06, 'n7': 0x07, 'n8': 0x08, 'n9': 0x09, 'n0': 0x0A,
  'su': null, 'sd': null, 'plus': null, 'minus': null, 'lap': null, 'lap1': null, 'lap2': null, 'reca': null, 'pwr': 0x0C,
}, true); // F13b: 시각 맞추기 (펌웨어 V26 이상)

// F36: Z25GR 게임타이머 (V23: b0~b3 = ICN 바이트 왼쪽부터, 점 b2.7, 시계BT b3.7, b4 = 진행·부저OFF·dn·조용히, b5 = 모드)
//   버튼 = 본체 버튼 (01 OK 02 RESET 03 K1 04 K2 05 C 06 M 07 S, +0x10 = 2초 길게)
const pZ25G = Prof('Z25G', 300.0, [8.0, 72.0, 170.0, 234.0], [0, 1, 2, 3], [_c6, _c6, _c6, _c6],
    [(152.0, 100.0, 2, 0x80)],
    [('진행', 4, 0x01), ('묵음', 4, 0x02), ('dn', 4, 0x04), ('신호', 3, 0x80), ('BT', -1, 0)], {
  'ok': 0x01, 'rst': 0x02, 'F1': 0x03, 'F2': 0x04, 'F3': 0x05, 'F4': 0x15, 'F5': 0x13, 'F6': 0x14,
  'F7': 0x16, 'F8': 0x17, 'F9': 0x08, 'left': 0x06, 'right': 0x07,
}, true, labels: {
  'ok': ('OK', '시작·정지'), 'rst': ('R', '리셋'),
  'F1': ('A', '출발값'), 'F2': ('B', '목표값'), 'F3': ('C', '메뉴'), 'F4': ('C 길게', '시계'),
  'F5': ('A 길게', '완료 알림'), 'F6': ('B 길게', '완료 알림'), 'F7': ('M 길게', '시 맞추기'), 'F8': ('S 길게', '분 맞추기'), 'F9': ('M+S', '00.00'),
  'left': ('M', null), 'right': ('S', null),
}, game: true);

// F18: ESP32 B16 모델 번호 -> 화면 (번호는 B16 스케치 모델 표와 같음, 0 = 미설정)
final List<(Prof, String)> kModels = [
  (pCT6D, 'CT15R 등 6자리'), (pCT4D, 'CT6W 4자리'), (pZT4D, 'ZT3AC · ZH65C'), (pZT8D, 'ZT8AC'),
  (pZH4W, 'ZH65DW 흰색'), (pZH4R, 'ZH65DR 빨강'), (pZC6D, 'ZCT3R6'), (pSK6R, '9016R 빨강'),
  (pSK6W, '9016W 흰색'), (pZC8R, 'ZCT8R 대형'), (pCT23, 'CT23AC 4자리'),
  (pZ25G, 'Z25GR 게임타이머'),
]; // kModels[n-1] = 모델 n

// F19: 목록에 보일 제목 - 괄호 (CT-6D) 등을 뺌
String plainTitle(Prof p) => p.title.replaceAll(RegExp(r'\s*\(.*?\)'), '');

Prof profOf(String? n) => (n ?? '').startsWith('Z25G')
    ? pZ25G
    : (n ?? '').startsWith('CT23')
    ? pCT23
    : (n ?? '').startsWith('ZC8R')
    ? pZC8R
    : (n ?? '').startsWith('SK6W')
    ? pSK6W
    : (n ?? '').startsWith('SK6')
    ? pSK6R
    : (n ?? '').startsWith('ZC6D')
    ? pZC6D
    : RegExp(r'^CT(6D|15R)').hasMatch(n ?? '')
    ? pCT6D
    : (n ?? '').startsWith('ZT4D')
        ? pZT4D
        : (n ?? '').startsWith('ZT8D')
            ? pZT8D
            : (n ?? '').startsWith('ZH4R')
                ? pZH4R
                : (n ?? '').startsWith('ZH4') ? pZH4W : pCT4D;

// 색
const cBody = Color(0xFF17181B);
const cPanel = Color(0xFF202226);
const cKey = Color(0xFF2C2F35);
const cInk = Color(0xFFEEF0F3);
const cDim = Color(0xFF8B9099);
const cLed = Color(0xFFFF2A1A);
const cLedOff = Color(0xFF241010);
// F10: ZT3AC RGB 7색 (1 빨강 2 초록 3 파랑 4 노랑 5 청록 6 자홍 7 흰색)
const kPal = [null, Color(0xFFFF2A1A), Color(0xFF2BDC4C), Color(0xFF2F7BFF), Color(0xFFFFD21A),
  Color(0xFF1AE3E3), Color(0xFFFF3AD8), Color(0xFFF4F6FA)];
Color? palOf(List<int> f, int i) => (f.length > i && f[i] >= 1 && f[i] <= 7) ? kPal[f[i]] : null;
const cBtOn = Color(0xFF3B8CFF);
const cBtOff = Color(0xFF0F1D3A);
const cGo = Color(0xFF1FAE5B);
const cStop = Color(0xFFB8322A);
const cRed = Color(0xFFC8342B);
const cBlue = Color(0xFF2563EB);
const cYellow = Color(0xFFF0C020);
const cWhite = Color(0xFFECEEF1);
const cGreen = Color(0xFF1F9D55);
const cPurple = Color(0xFF6A1BE6); // F13b: ZC6D 시계 버튼

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const Ct6wApp());
}

class Ct6wApp extends StatelessWidget {
  const Ct6wApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '타이머 리모컨',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: cBody,
        colorScheme: const ColorScheme.dark(primary: cBlue, surface: cPanel),
        useMaterial3: true,
      ),
      home: const RemotePage(),
    );
  }
}

// ---------------------------------------------------------------- 상태/통신

enum Link { idle, scanning, connecting, connected, retrying }

class RemotePage extends StatefulWidget {
  const RemotePage({super.key});
  @override
  State<RemotePage> createState() => _RemotePageState();
}

class _RemotePageState extends State<RemotePage> with WidgetsBindingObserver {
  BleDevice? _dev;
  BleCharacteristic? _rx;
  StreamSubscription? _connSub, _valSub, _scanSub;
  Link _link = Link.idle;
  String _status = '연결 안 됨';
  bool _want = false; // 사용자가 연결을 원함 (끊기면 다시 연결)
  bool _busy = false;
  List<int> _frame = List.filled(6, 0);
  DateTime _lastRx = DateTime.fromMillisecondsSinceEpoch(0);
  final List<int> _buf = [];
  Timer? _ping, _tick, _winT;
  DateTime _winUntil = DateTime(2000); // F36: 숫자 맞추기 성공 -> 화면 금색 깜박임
  bool _pwrArm = false;
  Timer? _pwrTimer;
  Prof _p = pCT4D;
  // F6
  bool _lkHas = false, _lkOk = true, _askingPin = false;
  String _alias = '';
  final Map<String, String> _pn = {}; // 프리셋 이름 (이 휴대폰에만)
  Timer? _rep, _autoT;
  bool _big = false;
  bool _autoOn = true; // 근처 오면 자동 연결
  bool _userOff = false; // 사용자가 끊기를 누름 -> 자동 연결 쉼
  bool _fg = true; // 앱이 화면에 보임

  bool get _connected => _link == Link.connected && _rx != null;
  bool get _stale => !_connected || DateTime.now().difference(_lastRx).inMilliseconds > 2500;

  @override
  void initState() {
    super.initState();
    Snd.i.load(); // F26 부저 소리 설정
    Snd.i.onPingChange = () { if (_connected) _key(Snd.i.pingCode == 0xFD ? 0xFD : 0xFC); }; // F33: 끌 때 FC = 본체 부저 바로 켬
    WidgetsBinding.instance.addObserver(this);
    _ping = Timer.periodic(const Duration(seconds: 4), (_) {
      if (_connected) _key(Snd.i.pingCode); // 핑: LD6 유지 + 화면 다시 보내기 (F27: FD = 본체 부저 끔)
    });
    _winT = Timer.periodic(const Duration(milliseconds: 225), (_) {
      if (mounted && DateTime.now().isBefore(_winUntil.add(const Duration(milliseconds: 300)))) setState(() {});
    });
    _tick = Timer.periodic(const Duration(milliseconds: 500), (_) {
      if (mounted) setState(() {}); // 신호 끊김 표시 갱신
    });
    SharedPreferences.getInstance().then((pr) {
      final v = pr.getString('prof');
      if (!mounted) return;
      setState(() {
        if (v == 'CT6D' || v == 'CT15R') _p = pCT6D;
        if (v == 'CT23') _p = pCT23;
        if (v == 'Z25G') _p = pZ25G;
        gZ25Col = pr.getString('z25col') ?? 'r';
        if (!kZ25Col.containsKey(gZ25Col)) gZ25Col = 'r';
        if (v == 'ZT4D') _p = pZT4D;
        if (v == 'ZT8D') _p = pZT8D;
        if (v == 'ZH4D' || v == 'ZH4W') _p = pZH4W;
        if (v == 'ZH4R') _p = pZH4R;
        if (v == 'ZC6D') _p = pZC6D;
        if (v == 'SK6R') _p = pSK6R;
        if (v == 'SK6W') _p = pSK6W;
        if (v == 'ZC8R') _p = pZC8R;
        _autoOn = pr.getBool('autoOn') ?? true;
      });
      _loadPresets();
    });
    // F6 근처 자동 연결: 끊겨 있으면 8초마다 3초 찾아서 기억한 타이머가 있으면 연결
    _autoT = Timer.periodic(const Duration(seconds: 8), (_) => _autoProbe());
    WidgetsBinding.instance.addPostFrameCallback((_) => _start(auto: true));
  }

  @override
  void dispose() {
    Snd.i.onPingChange = null; // F27
    WidgetsBinding.instance.removeObserver(this);
    _ping?.cancel();
    _tick?.cancel();
    _winT?.cancel();
    _pwrTimer?.cancel();
    _rep?.cancel();
    _autoT?.cancel();
    _connSub?.cancel();
    _valSub?.cancel();
    _scanSub?.cancel();
    WakelockPlus.disable();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    _fg = s == AppLifecycleState.resumed;
    // 다른 화면에 갔다가 돌아오면: 끊겨 있으면 다시 연결
    if (s == AppLifecycleState.resumed && _want && !_connected && !_busy) {
      _reconnect();
    }
  }

  void _setStatus(String t, Link l) {
    if (!mounted) return;
    setState(() {
      _status = t;
      _link = l;
    });
  }

  // 권한 + 블루투스 켜짐 확인
  Future<bool> _ready() async {
    try {
      await UniversalBle.requestPermissions(withAndroidFineLocation: false);
    } catch (_) {
      _setStatus('블루투스 권한을 허용해 주세요', Link.idle);
      return false;
    }
    var st = await UniversalBle.getBluetoothAvailabilityState();
    if (st != AvailabilityState.poweredOn) {
      try {
        await UniversalBle.enableBluetooth();
      } catch (_) {}
      await Future.delayed(const Duration(seconds: 1));
      st = await UniversalBle.getBluetoothAvailabilityState();
      if (st != AvailabilityState.poweredOn) {
        _setStatus('휴대폰 블루투스를 켜 주세요', Link.idle);
        return false;
      }
    }
    return true;
  }

  // 찾기: 4초 동안 CT4D-/CT6D- (예전 CT6W-/CT15R-) 를 모음
  Future<List<BleDevice>> _scan({int secs = 4}) async {
    final found = <String, BleDevice>{};
    _scanSub?.cancel();
    _scanSub = UniversalBle.scanStream.listen((d) {
      final n = d.name ?? '';
      if (kPrefixes.any(n.startsWith)) found[d.deviceId] = d;
    });
    try {
      await UniversalBle.startScan(
          scanFilter: ScanFilter(withNamePrefix: kPrefixes));
      await Future.delayed(Duration(seconds: secs));
    } finally {
      try {
        await UniversalBle.stopScan();
      } catch (_) {}
      await _scanSub?.cancel();
      _scanSub = null;
    }
    final list = found.values.toList()
      ..sort((a, b) => (a.name ?? '').compareTo(b.name ?? ''));
    return list;
  }

  // 시작/연결 버튼: auto=true 면 앱 켤 때 (기억한 기기나 1대뿐일 때만 자동 연결)
  Future<void> _start({bool auto = false, bool pickAlways = false}) async {
    if (_busy) return;
    _busy = true;
    _userOff = false;
    try {
      if (!await _ready()) return;
      _setStatus('시계 찾는 중…', Link.scanning);
      final list = await _scan();
      if (list.isEmpty) {
        _setStatus('타이머를 찾지 못했습니다 (시계 어댑터 전원 확인)', Link.idle);
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      final last = prefs.getString('lastId');
      BleDevice? pick;
      if (!pickAlways) {
        for (final d in list) {
          if (d.deviceId == last) pick = d;
        }
        if (pick == null && list.length == 1) pick = list.first;
      }
      if (pick == null) {
        if (auto) {
          _setStatus('연결을 눌러 시계를 고르세요', Link.idle);
          return;
        }
        pick = await _choose(list);
        if (pick == null) {
          _setStatus('선택 취소됨', Link.idle);
          return;
        }
      }
      await prefs.setString('lastId', pick.deviceId);
      _dev = pick;
      _want = true;
      await _link1();
    } catch (e) {
      _setStatus('연결 실패 - 다시 눌러 주세요', Link.idle);
    } finally {
      _busy = false;
    }
  }

  Future<BleDevice?> _choose(List<BleDevice> list) {
    return showModalBottomSheet<BleDevice>(
      context: context,
      backgroundColor: cPanel,
      builder: (c) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Padding(
              padding: EdgeInsets.all(16),
              child: Text('연결할 시계를 고르세요',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600))),
          for (final d in list)
            ListTile(
              leading: const Icon(Icons.bluetooth, color: cBtOn),
              title: Text(_shortName(d.name) ?? d.deviceId),
              subtitle: Text('${d.name ?? ''}  ${(d.name ?? '').startsWith('BTRM') ? '모델 미설정' : plainTitle(profOf(d.name))}', style: const TextStyle(color: cDim)),
              onTap: () => Navigator.pop(c, d),
            ),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }

  // 실제 연결 + 알림 켜기
  Future<void> _link1() async {
    final d = _dev!;
    _useProf(profOf(d.name));
    _devModel = -1;
    _setStatus('연결 중…', Link.connecting);
    _lkHas = false;
    _lkOk = true;
    _alias = '';
    await _connSub?.cancel();
    _connSub = d.connectionStream.listen((on) {
      if (!on) _lost();
    });
    await d.connect();
    await d.discoverServices();
    final svc = await d.getService(kNus);
    final rx = await svc.getCharacteristic(kRx);
    final tx = await svc.getCharacteristic(kTx);
    await _valSub?.cancel();
    _valSub = tx.onValueReceived.listen(_onData);
    await tx.notifications.subscribe();
    _rx = rx;
    _setStatus('연결됨 · ${_label()}', Link.connected);
    WakelockPlus.enable();
    await _send(_pkt(0x11, [])); // F18: 모델 묻기 (B16 이상만 대답)
    _key(Snd.i.pingCode); // 핑: 시계가 지금 화면을 바로 보냄 (F27: FD = 본체 부저 끔)
  }

  void _useProf(Prof p) {
    if (p == _p) return;
    setState(() {
      _p = p;
      _frame = List.filled(6, 0);
    });
    SharedPreferences.getInstance().then((pr) {
      pr.setString('prof', p.name);
      if (p.game && pr.getBool('snd_on') == null) Snd.i.setOn(true); // F36: 게임타이머는 휴대폰 소리 기본 켬 (팡파르)
    });
    _loadPresets();
  }

  // F18: ESP32 가 알려 준 모델 번호 (AA 11 01 n sum)
  int _devModel = -1; // -1 = 모름 (B15 이하 모듈)
  bool _choosing = false;
  void _onModel(int n) {
    _devModel = n;
    if (n >= 1 && n <= kModels.length) {
      _useProf(kModels[n - 1].$1);
    } else if (n == 0) {
      Future.delayed(const Duration(milliseconds: 300), _chooseModel);
    }
  }

  Future<void> _chooseModel() async {
    if (_choosing || !_connected || !mounted) return;
    if (_lkHas && !_lkOk) {
      _askPin();
      return;
    }
    _choosing = true;
    final n = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: cPanel,
      isScrollControlled: true,
      builder: (c) => SafeArea(
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Padding(
                padding: const EdgeInsets.all(16),
                child: Column(children: [
                  const Text('모델(제품) 고르기', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                  if (_devModel == 0)
                    const Padding(
                        padding: EdgeInsets.only(top: 6),
                        child: Text('이 리모컨 모듈은 아직 제품이 정해지지 않았습니다', style: TextStyle(color: cDim))),
                ])),
            for (var i = 1; i <= kModels.length; i++)
              ListTile(
                dense: true,
                leading: Text('$i', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                title: Text(kModels[i - 1].$2, style: const TextStyle(fontWeight: FontWeight.w600)), // F36: 모델 이름을 크게
                subtitle: Text(plainTitle(kModels[i - 1].$1), style: const TextStyle(color: cDim)),
                trailing: i == _devModel ? const Icon(Icons.check, color: cBtOn) : null,
                onTap: () => Navigator.pop(c, i),
              ),
            const SizedBox(height: 8),
          ]),
        ),
      ),
    );
    _choosing = false;
    if (n == null || !mounted) return;
    if (n == _devModel) {
      _setStatus('이미 ${kModels[n - 1].$2} 입니다', _link);
      return;
    }
    if (_devModel < 0) {
      _setStatus('이 모듈은 모델 바꾸기를 지원하지 않습니다 (ESP32 B16 이상 필요)', _link);
      return;
    }
    await _send(_pkt(0x11, [n]));
    _setStatus('모델 저장 (${kModels[n - 1].$2}) - 모듈이 다시 시작합니다', _link);
  }

  void _lost() {
    if (_link != Link.connected) return;
    _rx = null;
    WakelockPlus.disable();
    if (_want) {
      _reconnect();
    } else {
      _setStatus('연결 안 됨', Link.idle);
    }
  }

  // 자동 다시 연결: 10번까지
  Future<void> _reconnect() async {
    if (_busy || _dev == null) return;
    _busy = true;
    try {
      for (var i = 1; i <= 10 && _want; i++) {
        _setStatus('다시 연결 중… ($i)', Link.retrying);
        try {
          await _link1();
          return;
        } catch (_) {
          await Future.delayed(const Duration(milliseconds: 1500));
        }
      }
      _want = false;
      _setStatus('연결 끊김 - 연결을 다시 눌러 주세요', Link.idle);
    } finally {
      _busy = false;
    }
  }

  Future<void> _disconnect() async {
    _want = false;
    _userOff = true;
    _rx = null;
    WakelockPlus.disable();
    try {
      await _dev?.disconnect();
    } catch (_) {}
    _setStatus('연결 안 됨', Link.idle);
  }

  // 받은 데이터: AA 0D len seq b0..bN sum
  void _onData(Uint8List v) {
    _buf.addAll(v);
    if (_buf.length > 256) _buf.removeRange(0, _buf.length - 64);
    while (true) {
      while (_buf.isNotEmpty && _buf[0] != 0xAA) {
        _buf.removeAt(0);
      }
      if (_buf.length < 3) return;
      final len = _buf[2];
      final t = _buf[1];
      if (!((t == 0x0D && len >= 1 && len <= 12) || (t == 0x0E && len >= 3 && len <= 40) || (t == 0x11 && len == 1) || (t == 0x12 && len == 1))) {
        _buf.removeAt(0);
        continue;
      }
      final need = t == 0x0D ? len + 5 : len + 4;
      if (_buf.length < need) return;
      var sum = 0;
      for (var i = 1; i < need - 1; i++) {
        sum = (sum + _buf[i]) & 0xFF;
      }
      if (sum == _buf[need - 1] && t == 0x12) {
        final cn = _buf[3];
        _buf.removeRange(0, need);
        Snd.i.onTimer(cn); // F26: 타이머 부저 소리
        if ((cn >> 4) == 13) _winUntil = DateTime.now().add(const Duration(milliseconds: 4600)); // F36: 성공 깜박임
        continue;
      }
      if (sum == _buf[need - 1] && t == 0x11) {
        final m = _buf[3];
        _buf.removeRange(0, need);
        _onModel(m);
        continue;
      }
      if (sum == _buf[need - 1] && t == 0x0E) {
        final d = _buf.sublist(3, need - 1);
        _buf.removeRange(0, need);
        _onLock(d);
        continue;
      }
      if (sum == _buf[need - 1]) {
        final f = _buf.sublist(4, need - 1);
        _buf.removeRange(0, need);
        if (mounted) {
          setState(() {
            _frame = f.length >= 6 ? f : [...f, ...List.filled(6 - f.length, 0)];
            _lastRx = DateTime.now();
          });
        }
      } else {
        _buf.removeAt(0);
      }
    }
  }

  // ---------------------------------------------------------------- F6 잠금·이름
  // 받음: AA 0E n [비밀번호있음 인증됨 결과 이름...] sum
  // 보냄: AA 0E 04 d1..d4 sum 입력 / AA 0F 04 d.. sum 정하기 / AA 0F 00 sum 없애기 / AA 10 n 이름 sum
  String? _shortName(String? n) {
    if (n == null) return null;
    final i = n.indexOf('-');
    return i > 0 && i < n.length - 1 ? n.substring(i + 1) : n;
  }

  String _label() => _alias.isNotEmpty ? _alias : (_shortName(_dev?.name) ?? _p.name);

  List<int> _pkt(int t, List<int> data) {
    final p = [0xAA, t, data.length, ...data];
    var s = 0;
    for (var i = 1; i < p.length; i++) {
      s = (s + p[i]) & 0xFF;
    }
    return [...p, s];
  }

  void _onLock(List<int> d) {
    final res = d[2];
    String alias = '';
    try {
      alias = utf8.decode(d.sublist(3), allowMalformed: true);
    } catch (_) {}
    setState(() {
      _lkHas = d[0] == 1;
      _lkOk = d[1] == 1;
      _alias = alias;
    });
    const msg = {2: '비밀번호가 틀렸습니다', 3: '5번 틀려서 30초 동안 막혔습니다', 4: '비밀번호를 먼저 넣어 주세요', 5: '저장했습니다'};
    if (_connected) _setStatus('${msg[res] != null ? '${msg[res]} · ' : '연결됨 · '}${_label()}', Link.connected);
    if (_lkHas && !_lkOk && res != 3) _askPin();
  }

  Future<String?> _ask(String title, String text, {String init = '', bool pin = false, int max = 24}) {
    final c = TextEditingController(text: init);
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: cPanel,
        title: Text(title),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(text, style: const TextStyle(color: cDim, fontSize: 14)),
          const SizedBox(height: 12),
          TextField(
            controller: c,
            autofocus: true,
            maxLength: max,
            obscureText: pin,
            keyboardType: pin ? TextInputType.number : TextInputType.text,
            inputFormatters: pin ? [FilteringTextInputFormatter.digitsOnly] : null,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, letterSpacing: pin ? 8 : 0),
            onSubmitted: (v) => Navigator.pop(ctx, v),
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('취소')),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: const Text('확인')),
        ],
      ),
    );
  }

  Future<void> _askPin() async {
    if (_askingPin || !mounted) return;
    _askingPin = true;
    final v = await _ask('비밀번호', '이 타이머는 잠겨 있습니다. 숫자 4자리를 넣어 주세요.', pin: true, max: 4);
    _askingPin = false;
    if (v == null) return;
    if (!RegExp(r'^\d{4}$').hasMatch(v)) {
      _askPin();
      return;
    }
    _send(_pkt(0x0E, v.codeUnits.map((c) => c - 48).toList()));
  }

  Future<void> _settingsSheet() async {
    final what = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: cPanel,
      builder: (c) => SafeArea(
        child: StatefulBuilder(
          builder: (c, setS) => Column(mainAxisSize: MainAxisSize.min, children: [
            const Padding(
                padding: EdgeInsets.all(16),
                child: Text('리모컨 설정', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600))),
            ListTile(
                leading: const Icon(Icons.swap_horiz),
                title: const Text('다른 타이머 연결'),
                subtitle: const Text('근처 타이머 목록에서 고르기', style: TextStyle(color: cDim)),
                onTap: () => Navigator.pop(c, 1)),
            ListTile(
                enabled: _connected,
                leading: const Icon(Icons.edit),
                title: const Text('타이머 이름 바꾸기'),
                subtitle: Text(_connected ? '지금: ${_label()}' : '연결 후 사용', style: const TextStyle(color: cDim)),
                onTap: () => Navigator.pop(c, 2)),
            ListTile(
                enabled: _connected,
                leading: const Icon(Icons.lock_outline),
                title: Text(_lkHas ? '비밀번호 바꾸기' : '비밀번호 정하기 (연결 잠금)'),
                onTap: () => Navigator.pop(c, 3)),
            if (_lkHas)
              ListTile(
                  enabled: _connected,
                  leading: const Icon(Icons.lock_open),
                  title: const Text('비밀번호 없애기'),
                  onTap: () => Navigator.pop(c, 4)),
            ListTile(
                enabled: _connected,
                leading: const Icon(Icons.category_outlined),
                title: const Text('모델(제품) 바꾸기'),
                subtitle: Text(
                    !_connected
                        ? '연결 후 사용'
                        : _devModel > 0
                            ? '지금: ${_devModel}번 ${kModels[_devModel - 1].$2}'
                            : _devModel == 0
                                ? '지금: 미설정'
                                : 'ESP32 B16 이상에서 사용',
                    style: const TextStyle(color: cDim)),
                onTap: () => Navigator.pop(c, 5)),
            ListTile(
                leading: const Icon(Icons.volume_up_outlined),
                title: const Text('부저 소리 (휴대폰)'),
                subtitle: Text(Snd.i.on ? '켜짐 · 종소리, 축하 멜로디, 휴대폰 파일' : '꺼짐 · 타이머 부저를 휴대폰·블루투스 스피커로',
                    style: const TextStyle(color: cDim)),
                onTap: () => Navigator.pop(c, 6)),
            SwitchListTile(
              secondary: const Icon(Icons.near_me),
              title: const Text('근처 오면 자동 연결'),
              subtitle: const Text('앱이 켜져 있을 때, 마지막 타이머', style: TextStyle(color: cDim)),
              value: _autoOn,
              onChanged: (v) {
                setS(() => _autoOn = v);
                setState(() {});
                SharedPreferences.getInstance().then((pr) => pr.setBool('autoOn', v));
              },
            ),
            const SizedBox(height: 8),
          ]),
        ),
      ),
    );
    if (what == null || !mounted) return;
    if (what == 6) {
      await Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SoundPage()));
      if (mounted) setState(() {});
      return;
    }
    if (what == 1) {
      if (_connected) await _disconnect();
      _start(pickAlways: true);
      return;
    }
    if (!_connected) return;
    if (_lkHas && !_lkOk) {
      _askPin();
      return;
    }
    if (what == 2) {
      final n = await _ask('타이머 이름', '블루투스 이름 뒤에 붙습니다 (예: 1번 링). 한글 8자까지 · 비우면 기본 이름',
          init: _alias, max: 12);
      if (n == null) return;
      final b = utf8.encode(n.trim());
      if (b.length > 24) {
        _setStatus('이름이 너무 깁니다 (한글 8자까지)', _link);
        return;
      }
      await _send(_pkt(0x10, b));
      _setStatus('이름 저장 - 타이머 모듈이 다시 시작합니다', _link);
    } else if (what == 3) {
      final a = await _ask('새 비밀번호', '숫자 4자리. 잊으면 ESP32 보드의 BOOT 버튼을 5초 누르면 지워집니다.', pin: true, max: 4);
      if (a == null) return;
      if (!RegExp(r'^\d{4}$').hasMatch(a)) {
        _setStatus('숫자 4자리로 넣어 주세요', _link);
        return;
      }
      final b2 = await _ask('한 번 더', '같은 비밀번호를 다시 넣어 주세요', pin: true, max: 4);
      if (b2 != a) {
        _setStatus('두 번 넣은 비밀번호가 다릅니다', _link);
        return;
      }
      _send(_pkt(0x0F, a.codeUnits.map((c) => c - 48).toList()));
    } else if (what == 4) {
      _send(_pkt(0x0F, []));
    } else if (what == 5) {
      _chooseModel();
    }
  }

  // ---------------------------------------------------------------- F6 프리셋 이름
  Future<void> _loadPresets() async {
    final pr = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _pn.clear();
      for (final id in kPreset) {
        final v = pr.getString('pn_${_p.name}_$id');
        if (v != null && v.isNotEmpty) _pn[id] = v;
      }
    });
  }

  Future<void> _renamePreset(String id) async {
    HapticFeedback.mediumImpact();
    final v = await _ask('$id 이름', '예: 1라운드 3분 · 비우면 이름 지움', init: _pn[id] ?? '', max: 10);
    if (v == null) return;
    final pr = await SharedPreferences.getInstance();
    if (v.trim().isEmpty) {
      await pr.remove('pn_${_p.name}_$id');
    } else {
      await pr.setString('pn_${_p.name}_$id', v.trim());
    }
    _loadPresets();
  }

  // ---------------------------------------------------------------- F6 길게 누르기 반복
  void _repStart(String id) {
    final k = _p.keys[id];
    if (k == null || !_connected) return;
    _press(k);
    _rep?.cancel();
    _rep = Timer(const Duration(milliseconds: 400), () {
      _rep = Timer.periodic(const Duration(milliseconds: 150), (_) {
        if (_connected) _key(k);
      });
    });
  }

  void _repStop() {
    _rep?.cancel();
    _rep = null;
  }

  // ---------------------------------------------------------------- F6 근처 자동 연결
  Future<void> _autoProbe() async {
    if (!_autoOn || _userOff || !_fg || _busy || _connected || _want || _big) return;
    final pr = await SharedPreferences.getInstance();
    final last = pr.getString('lastId');
    if (last == null) return;
    try {
      if (await UniversalBle.getBluetoothAvailabilityState() != AvailabilityState.poweredOn) return;
    } catch (_) {
      return;
    }
    _busy = true;
    BleDevice? hit;
    try {
      final list = await _scan(secs: 3);
      for (final d in list) {
        if (d.deviceId == last) hit = d;
      }
    } catch (_) {
    } finally {
      _busy = false;
    }
    if (hit == null || _connected || _userOff) {
      if (mounted && _link == Link.idle) _setStatus('근처 타이머 기다리는 중…', Link.idle);
      return;
    }
    _dev = hit;
    _want = true;
    _busy = true;
    try {
      await _link1();
    } catch (_) {
      _want = false;
      _setStatus('자동 연결 실패 - 연결을 눌러 주세요', Link.idle);
    } finally {
      _busy = false;
    }
  }

  // ---------------------------------------------------------------- F6 큰 화면
  void _enterBig() {
    setState(() => _big = true);
    SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight, DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  void _leaveBig() {
    setState(() => _big = false);
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  // 보내기
  Future<void> _send(List<int> bytes) async {
    final rx = _rx;
    if (rx == null) return;
    try {
      await rx.write(bytes, withResponse: false);
    } catch (_) {
      _setStatus('보내기 실패 - 다시 눌러 주세요', _link);
    }
  }

  void _key(int k) => _send([0xAA, 0x0C, k, (0x0C + k) & 0xFF]);

  void _press(int k) {
    HapticFeedback.lightImpact();
    _key(k);
  }

  void _syncTime() {
    final t = DateTime.now();
    final p = [
      0xAA, 0x09, 0x20, t.year % 100, t.month, t.day, t.weekday % 7, // 요일 0=일
      t.hour, t.minute, t.second
    ];
    var s = 0;
    for (var i = 1; i <= 9; i++) {
      s = (s + p[i]) & 0xFF;
    }
    p.add(s);
    _send(p);
    String two(int n) => n.toString().padLeft(2, '0');
    if (_connected) {
      _setStatus('시각 보냄 ${two(t.hour)}:${two(t.minute)}:${two(t.second)}', Link.connected);
    }
  }

  void _power() {
    if (!_pwrArm) {
      setState(() => _pwrArm = true);
      _pwrTimer = Timer(const Duration(seconds: 2), () {
        if (mounted) setState(() => _pwrArm = false);
      });
      return;
    }
    _pwrTimer?.cancel();
    setState(() => _pwrArm = false);
    final k = _p.keys['pwr'];
    if (k != null) _press(k);
  }

  // ---------------------------------------------------------------- 화면

  @override
  Widget build(BuildContext context) {
    final on = _connected;
    if (_big) {
      // F6 큰 화면: 숫자만 가득, 누르거나 뒤로 가기로 돌아옴
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (did, _) {
          if (!did) _leaveBig();
        },
        child: Scaffold(
          backgroundColor: const Color(0xFF060606),
          body: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _leaveBig,
            child: Center(child: Padding(padding: const EdgeInsets.all(16), child: _face(big: true))),
          ),
        ),
      );
    }
    return Scaffold(
      body: SafeArea(
        child: Stack(children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 32),
              children: _p.lz ? _bodyZ(on) : [
                _topBar(),
                const SizedBox(height: 10),
                _face(),
                const SizedBox(height: 14),
                Row(children: [
                  Expanded(flex: 14, child: _btn('시작 / 정지', 'ok', bg: cGo, h: 76, fs: 22, bold: true, enabled: on)),
                  const SizedBox(width: 10),
                  Expanded(flex: 10, child: _btn('리셋', 'rst', bg: cStop, h: 76, fs: 22, bold: true, enabled: on)),
                ]),
                _title('모드'),
                _grid(5, _only([
                  ('F1', cRed), ('F2', cBlue), ('F3', cYellow), ('F4', cWhite), ('F5', cGreen),
                  ('F6', cGreen), ('F7', cGreen), ('F8', cGreen), ('F9', cGreen), ('F10', cWhite),
                  ('F11', cYellow), ('F12', cWhite), ('F0', cKey),
                ].map((m) => (m.$1, _mode(m.$1, m.$1, m.$2)))), tail: _mode('시계', 'clk', cKey), tailSpan: 2),
                _title('설정'),
                _settings(on),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: _raw('큰 화면', _enterBig)),
                  const SizedBox(width: 8),
                  Expanded(child: _raw('리모컨 설정', _settingsSheet)),
                ]),
                const SizedBox(height: 12),
                _fold('숫자 입력', [
                  _grid(5, [
                    for (var n = 1; n <= 9; n++) _btn('$n', 'n$n', enabled: on),
                    _btn('0', 'n0', enabled: on),
                  ]),
                ]),
                const SizedBox(height: 12),
                _fold('기타 기능', [
                  _grid(4, _only([
                    ('su', 'SU'), ('sd', 'SD'), ('plus', '＋'), ('minus', '－'),
                    ('lap', 'LAP'), ('lap1', _la('1')), ('lap2', _la('2')), ('lap3', _la('3')), ('reca', 'RECA'),
                  ].map((b) => (b.$1, _btn(b.$2, b.$1, enabled: on))))),
                  const SizedBox(height: 8),
                  Row(children: [
                    if (_p.time) ...[
                      Expanded(flex: 2, child: _raw('휴대폰 시각으로 시계 맞추기', _syncTime, enabled: on)),
                      const SizedBox(width: 8),
                    ],
                    Expanded(child: _raw(_pwrArm ? '한 번 더' : '전원', _power,
                        bg: _pwrArm ? cStop : cKey, enabled: on)),
                  ]),
                ]),
                const SizedBox(height: 14),
                Text('버튼은 IR 리모컨과 같은 동작을 합니다. 화면은 시계 본체에서 받은 그대로 표시됩니다.\n${_p.models}(앱 $kAppVersion)',
                    style: const TextStyle(fontSize: 13, color: cDim)),
              ],
            ),
          ),
        ),
        if (_etcPop && _p.lz) _etcFloat(on),
        if (_modePop && _p.lz) _modeFloat(on),
        ]),
      ),
    );
  }

  // F25: 떠 있는 기타 기능 창
  bool _etcPop = false;
  double _etcTop = 0;
  final GlobalKey _faceKey = GlobalKey();

  void _openEtc() {
    double top = 160;
    final fb = _faceKey.currentContext?.findRenderObject() as RenderBox?;
    if (fb != null && fb.hasSize) {
      final y = fb.localToGlobal(Offset(0, fb.size.height)).dy - MediaQuery.of(context).padding.top;
      top = y + 8;
    }
    final h = MediaQuery.of(context).size.height;
    setState(() {
      _etcTop = top.clamp(0.0, h * 0.6);
      _etcPop = true;
    });
  }

  Widget _etcFloat(bool on) {
    final h = MediaQuery.of(context).size.height;
    return Positioned(
      top: _etcTop,
      left: 0,
      right: 0,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Material(
              color: cPanel,
              elevation: 12,
              shadowColor: Colors.black,
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onVerticalDragUpdate: (d) => setState(() => _etcTop = (_etcTop + d.delta.dy).clamp(0.0, h - 160)),
                    child: Row(children: [
                      const Icon(Icons.drag_indicator, color: cDim, size: 20),
                      const SizedBox(width: 6),
                      const Expanded(child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text('기타 기능  (끌어서 이동)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)))),
                      IconButton(
                          tooltip: '닫기',
                          icon: const Icon(Icons.close),
                          onPressed: () => setState(() => _etcPop = false)),
                    ]),
                  ),
                  ..._etcKids(on),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _topBar() {
    final dot = switch (_link) {
      Link.connected => cGo,
      Link.idle => const Color(0xFF555555),
      _ => const Color(0xFFE0A019),
    };
    final connected = _connected;
    return Row(children: [
      Container(width: 10, height: 10, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
      const SizedBox(width: 10),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(plainTitle(_p), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          Row(children: [
            Flexible(child: Text(_status, style: const TextStyle(fontSize: 14, color: cDim), overflow: TextOverflow.ellipsis)),
            if (_connected && _lkHas)
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Icon(_lkOk ? Icons.lock_open : Icons.lock, size: 15, color: _lkOk ? cDim : const Color(0xFFE0A019)),
              ),
          ]),
        ]),
      ),
      SizedBox(
        height: 48,
        child: FilledButton(
          style: FilledButton.styleFrom(
              backgroundColor: connected ? cKey : const Color(0xFF2B5CFF),
              foregroundColor: cInk,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          onPressed: _busy && !connected ? null : () => connected ? _disconnect() : _start(),
          child: Text(connected ? '끊기' : '연결', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ),
      ),
    ]);
  }

  Widget _face({bool big = false}) {
    final stale = _stale;
    final f = _frame;
    final p = _p;
    final ind = <Widget>[];
    for (final (n, i, m) in p.leds) {
      if (ind.isNotEmpty) ind.add(SizedBox(width: big ? 28 : (p.leds.length > 3 ? 12 : 22)));
      final lit = i < 0 ? !stale : (f[i] & m) != 0;
      ind.add(n == 'BT'
          ? Icon(Icons.bluetooth, size: 20, color: lit ? cBtOn : cBtOff,
              shadows: lit ? const [Shadow(color: cBtOn, blurRadius: 6)] : null)
          : _ind(n, lit, big: big, c: (p.rgb && n == 'PM') ? palOf(f, 7) : null));
    }
    final now = DateTime.now();
    final win = now.isBefore(_winUntil) && (now.millisecondsSinceEpoch ~/ 450).isEven; // F36
    if (big) {
      return Container(
        foregroundDecoration: win ? BoxDecoration(border: Border.all(color: const Color(0xFFFFD21A), width: 10)) : null, // 크기 변화 없이 테두리만
        padding: const EdgeInsets.all(10),
        child: Opacity(
        opacity: stale ? 0.35 : 1,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Flexible(child: AspectRatio(aspectRatio: p.w / 112, child: CustomPaint(painter: SegPainter(f, p)))),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: ind),
        ]),
      ));
    }
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 18, 14, 12),
      decoration: BoxDecoration(color: const Color(0xFF060606), borderRadius: BorderRadius.circular(18),
          boxShadow: win ? const [BoxShadow(color: Color(0xFFFFD21A), blurRadius: 30)] : null),
      foregroundDecoration: win ? BoxDecoration(borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFFFD21A), width: 4)) : null, // F36: 성공 깜박임
      child: Stack(alignment: Alignment.center, children: [
        Opacity(
          opacity: stale ? 0.35 : 1,
          child: Column(children: [
            AspectRatio(aspectRatio: p.w / 112, child: CustomPaint(painter: SegPainter(f, p))),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: ind),
          ]),
        ),
        if (stale)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              _connected ? '시계에서 화면 신호가 오지 않습니다 (어댑터 전원 확인)' : '위쪽 연결을 누르고 타이머를 고르세요',
              textAlign: TextAlign.center,
              style: const TextStyle(color: cDim, fontSize: 15),
            ),
          ),
      ]),
    );
  }

  Widget _ind(String t, bool on, {bool big = false, Color? c}) => Row(children: [
        Container(
          width: big ? 16 : 9,
          height: big ? 16 : 9,
          decoration: BoxDecoration(
              color: on ? (c ?? cLed) : cLedOff,
              shape: BoxShape.circle,
              boxShadow: on ? [BoxShadow(color: c ?? cLed, blurRadius: 6)] : null),
        ),
        const SizedBox(width: 5),
        Text(t, style: TextStyle(fontSize: big ? 20 : 12, color: const Color(0xFF6B6F77))),
      ]);

  // F13b: ZC6D 배치 (화면 - 시작/리셋 - 설정 - 숫자 - 모드 - 기타)
  List<Widget> _bodyZ(bool on) => [
        _topBar(),
        const SizedBox(height: 10),
        KeyedSubtree(key: _faceKey, child: _face()),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(flex: 14, child: _btn('시작 / 정지', 'ok', bg: cGo, h: 76, fs: 22, bold: true, enabled: on)),
          const SizedBox(width: 10),
          Expanded(flex: 10, child: _btn('리셋', 'rst', bg: cStop, h: 76, fs: 22, bold: true, enabled: on)),
        ]),
        _title('설정'),
        _settingsZ(on),
        const SizedBox(height: 12),
        if (_p.keys['n1'] != null)
        _panel('숫자 입력', [
          _grid(5, [
            for (var n = 1; n <= 9; n++) _btn('$n', 'n$n', enabled: on),
            _btn('0', 'n0', enabled: on),
          ]),
        ]),
        _modeHead(),
        if (!_modePop) _modeGrid(on),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.fromLTRB(10, 4, 10, 12),
          decoration: BoxDecoration(color: cPanel, borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            _etcHead(),
            if (!_etcPop) ...[const SizedBox(height: 4), ..._etcKids(on)],
          ]),
        ),
        const SizedBox(height: 14),
        Text('버튼은 IR 리모컨과 같은 동작을 합니다. 화면은 시계 본체에서 받은 그대로 표시됩니다.\n${_p.models}(앱 $kAppVersion)',
            style: const TextStyle(fontSize: 13, color: cDim)),
      ];

  // F28: 모드 버튼 (본문 / 떠 있는 창 공용)
  Widget _modeGrid(bool on) => _grid(5, [
        ..._only([
          ('F1', cRed), ('F2', cBlue), ('F3', cYellow), ('F4', cWhite), ('F5', cGreen),
          ('F6', cGreen), ('F7', cGreen), ('F8', cGreen), ('F9', cGreen), ('F10', cWhite),
          ('F11', cYellow), ('F12', cWhite), ('F0', cKey),
        ].map((m) => (m.$1, _mode(m.$1, m.$1, m.$2)))),
        _mode('시계', 'clk', cPurple),
      ]);

  // F28: 모드 제목 + "화면 위로 띄우기"
  bool _modePop = false;
  double _modeTop = 0;

  Widget _modeHead() => Padding(
        padding: const EdgeInsets.fromLTRB(2, 8, 0, 2),
        child: Row(children: [
          const Text('모드', style: TextStyle(fontSize: 14, color: cDim, fontWeight: FontWeight.w600)),
          const Spacer(),
          TextButton.icon(
            onPressed: _modePop ? () => setState(() => _modePop = false) : _openMode,
            icon: Icon(_modePop ? Icons.close : Icons.open_in_new, size: 18),
            label: Text(_modePop ? '띄운 창 닫기' : '화면 위로 띄우기'),
          ),
        ]),
      );

  void _openMode() {
    double top = 160;
    final fb = _faceKey.currentContext?.findRenderObject() as RenderBox?;
    if (fb != null && fb.hasSize) {
      final y = fb.localToGlobal(Offset(0, fb.size.height)).dy - MediaQuery.of(context).padding.top;
      top = y + 8;
    }
    final h = MediaQuery.of(context).size.height;
    setState(() {
      _modeTop = top.clamp(0.0, h * 0.6);
      _modePop = true;
    });
  }

  Widget _modeFloat(bool on) {
    final h = MediaQuery.of(context).size.height;
    return Positioned(
      top: _modeTop,
      left: 0,
      right: 0,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Material(
              color: cPanel,
              elevation: 12,
              shadowColor: Colors.black,
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onVerticalDragUpdate: (d) => setState(() => _modeTop = (_modeTop + d.delta.dy).clamp(0.0, h - 160)),
                    child: Row(children: [
                      const Icon(Icons.drag_indicator, color: cDim, size: 20),
                      const SizedBox(width: 6),
                      const Expanded(child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text('모드  (끌어서 이동)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)))),
                      IconButton(
                          tooltip: '닫기',
                          icon: const Icon(Icons.close),
                          onPressed: () => setState(() => _modePop = false)),
                    ]),
                  ),
                  _modeGrid(on),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // F25: 기타 기능 제목 + "화면 위로 띄우기"
  Widget _etcHead() => Row(children: [
        const Padding(
            padding: EdgeInsets.fromLTRB(4, 6, 0, 6),
            child: Text('기타 기능', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15))),
        const Spacer(),
        TextButton.icon(
          onPressed: _etcPop ? () => setState(() => _etcPop = false) : _openEtc,
          icon: Icon(_etcPop ? Icons.close : Icons.open_in_new, size: 18),
          label: Text(_etcPop ? '띄운 창 닫기' : '화면 위로 띄우기'),
        ),
      ]);

  List<Widget> _etcKids(bool on) => [
          if (_only([('su', _e), ('sd', _e), ('plus', _e), ('minus', _e), ('lap', _e), ('lap1', _e), ('lap2', _e), ('lap3', _e), ('reca', _e)]).isNotEmpty) ...[
            _grid(4, _only([
              ('su', 'SU'), ('sd', 'SD'), ('plus', '＋'), ('minus', '－'),
              ('lap', 'LAP'), ('lap1', _la('1')), ('lap2', _la('2')), ('lap3', _la('3')), ('reca', 'RECA'),
            ].map((b) => (b.$1, _btn(b.$2, b.$1, enabled: on))))),
            const SizedBox(height: 8),
          ],
          Row(children: [
            Expanded(child: _raw('큰 화면', _enterBig)),
            const SizedBox(width: 8),
            if (_p.game) ...[
              Expanded(child: _raw('숫자 색: ${kZ25Col[gZ25Col]!.$1}', _nextCol)),
              const SizedBox(width: 8),
            ],
            Expanded(child: _raw('리모컨 설정', _settingsSheet)),
          ]),
          if (_p.time) ...[
            const SizedBox(height: 8),
            _raw('휴대폰 시각으로 시계 맞추기', _syncTime, enabled: on),
          ],
      ];

  static const Widget _e = SizedBox();

  // F36: Z25GR 숫자 색 빨강 -> 흰색 -> 초록
  void _nextCol() {
    const o = ['r', 'w', 'g'];
    setState(() => gZ25Col = o[(o.indexOf(gZ25Col) + 1) % 3]);
    SharedPreferences.getInstance().then((pr) => pr.setString('z25col', gZ25Col));
  }

  // 접지 않는 판 (제목 + 버튼)
  Widget _panel(String t, List<Widget> kids) => Container(
        padding: const EdgeInsets.fromLTRB(10, 12, 10, 12),
        decoration: BoxDecoration(color: cPanel, borderRadius: BorderRadius.circular(14)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
              child: Text(t, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15))),
          ...kids,
        ]),
      );

  // F13b: 설정판 3줄 x 5칸  [SHIFT][ ][▲][ ][EXIT] / [SET][◀][OK][▶][MUTE] / [POWER][ ][▼][ ][AL]
  Widget _settingsZ(bool on) {
    Widget arrow(IconData i, String id) => Listener(
          onPointerDown: on ? (_) => _repStart(id) : null,
          onPointerUp: (_) => _repStop(),
          onPointerCancel: (_) => _repStop(),
          child: SizedBox(
            height: 48,
            child: FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: cKey,
                  foregroundColor: cInk,
                  disabledBackgroundColor: cKey.withValues(alpha: 0.35),
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              onPressed: on ? () {} : null,
              child: Icon(i, size: 30),
            ),
          ),
        );
    final ok = SizedBox(
      height: 52,
      child: FilledButton(
        style: FilledButton.styleFrom(
            backgroundColor: cGo,
            foregroundColor: cInk,
            disabledBackgroundColor: cGo.withValues(alpha: 0.35),
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        onPressed: on ? () => _press(_p.keys['ok']!) : null,
        child: const Text('OK', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      ),
    );
    final pwr = SizedBox(
      height: 48,
      child: FilledButton(
        style: FilledButton.styleFrom(
            backgroundColor: _pwrArm ? cStop : cKey,
            foregroundColor: _pwrArm ? cInk : const Color(0xFFFF3B30),
            disabledBackgroundColor: cKey.withValues(alpha: 0.35),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        onPressed: on ? _power : null,
        child: Text(_pwrArm ? '한 번 더' : 'POWER', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      ),
    );
    const gap = SizedBox(width: 6);
    if (_p.game) {
      // F36: Z25GR = [M] [OK] [S]
      return Row(children: [
        Expanded(child: _btn('M', 'left', h: 52, fs: 22, bold: true, enabled: on)), gap,
        Expanded(child: ok), gap,
        Expanded(child: _btn('S', 'right', h: 52, fs: 22, bold: true, enabled: on)),
      ]);
    }
    Widget row(List<Widget> c) => Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Expanded(flex: 16, child: c[0]), gap,
          Expanded(flex: 9, child: c[1]), gap,
          Expanded(flex: 10, child: c[2]), gap,
          Expanded(flex: 9, child: c[3]), gap,
          Expanded(flex: 16, child: c[4]),
        ]);
    const e = SizedBox();
    return Column(children: [
      row([_btn('SHIFT', 'shift', enabled: on), e, arrow(Icons.arrow_drop_up, 'up'), e, _btn('EXIT', 'exit', enabled: on)]),
      const SizedBox(height: 8),
      row([_btn('SET', 'set', enabled: on), arrow(Icons.arrow_left, 'left'), ok, arrow(Icons.arrow_right, 'right'),
           _btn('MUTE', 'mute', enabled: on)]),
      const SizedBox(height: 8),
      row([pwr, e, arrow(Icons.arrow_drop_down, 'down'), e, _btn('AL', 'al', enabled: on)]),
    ]);
  }

  Widget _title(String t) => Padding(
        padding: const EdgeInsets.fromLTRB(2, 16, 2, 8),
        child: Text(t, style: const TextStyle(fontSize: 14, color: cDim, fontWeight: FontWeight.w600)),
      );

  Widget _fold(String t, List<Widget> kids) => Container(
        decoration: BoxDecoration(color: cPanel, borderRadius: BorderRadius.circular(14)),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            title: Text(t, style: const TextStyle(fontWeight: FontWeight.w600)),
            childrenPadding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
            children: kids,
          ),
        ),
      );

  // n 칸 격자 (tail 은 마지막 줄에서 tailSpan 칸 차지)
  Widget _grid(int n, List<Widget> items, {Widget? tail, int tailSpan = 1}) {
    final cells = <List<Widget>>[];
    var row = <Widget>[];
    var used = 0;
    void push(Widget w, int span) {
      if (used + span > n) {
        cells.add(row);
        row = [];
        used = 0;
      }
      row.add(Expanded(flex: span, child: w));
      used += span;
    }

    for (final w in items) {
      push(w, 1);
    }
    if (tail != null) push(tail, tailSpan);
    if (row.isNotEmpty) {
      while (used < n) {
        row.add(const Expanded(child: SizedBox()));
        used++;
      }
      cells.add(row);
    }
    return Column(children: [
      for (var i = 0; i < cells.length; i++)
        Padding(
          padding: EdgeInsets.only(top: i == 0 ? 0 : 8),
          child: Row(children: [
            for (var j = 0; j < cells[i].length; j++) ...[
              if (j > 0) const SizedBox(width: 8),
              cells[i][j],
            ]
          ]),
        ),
    ]);
  }

  // 이 제품에 없는 버튼(코드 null)은 빼고 격자에 넣음
  String _la(String n) => _p.name == 'CT23' ? 'LA$n' : 'LAP$n'; // F23: CT23AC 리모컨 표기

  List<Widget> _only(Iterable<(String, Widget)> items) =>
      [for (final (id, w) in items) if (_p.keys[id] != null) w];

  Widget _mode(String t, String id, Color bg) => _btn(t, id, bg: bg, fs: 17, bold: true, enabled: _connected);

  Widget _btn(String t, String id,
          {Color bg = cKey, double h = 48, double fs = 16, bool bold = false, bool enabled = true}) {
    final k = _p.keys[id];
    final en = enabled && k != null;
    final lb = _p.labels[id]; // F36: 제품별 버튼 이름 (반복·이름 붙이기 없음)
    if (lb != null) {
      return _raw(lb.$1, () { if (k != null) _press(k); }, bg: bg, h: h, fs: fs, bold: bold, enabled: en, sub: lb.$2);
    }
    if (kRepeat.contains(id)) {
      // F6: 누르고 있으면 반복 (누를 때 1번 + 0.4초 뒤 0.15초마다)
      return Listener(
        onPointerDown: en ? (_) => _repStart(id) : null,
        onPointerUp: (_) => _repStop(),
        onPointerCancel: (_) => _repStop(),
        child: _raw(t, () {}, bg: bg, h: h, fs: fs, bold: bold, enabled: en),
      );
    }
    if (kPreset.contains(id)) {
      // F6: 길게 누르면 프리셋 이름 붙이기
      return _raw(t, () { if (k != null) _press(k); }, bg: bg, h: h, fs: fs, bold: bold, enabled: en,
          long: () => _renamePreset(id), sub: _pn[id]);
    }
    return _raw(t, () { if (k != null) _press(k); }, bg: bg, h: h, fs: fs, bold: bold, enabled: en);
  }

  Widget _raw(String t, VoidCallback on,
      {Color bg = cKey, double h = 48, double fs = 16, bool bold = false, bool enabled = true,
      VoidCallback? long, String? sub}) {
    final light = bg.computeLuminance() > 0.45; // 노랑/흰색 버튼은 검정 글자
    return SizedBox(
      height: h,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: light ? const Color(0xFF1A1A1A) : cInk,
          disabledBackgroundColor: bg.withValues(alpha: 0.35),
          disabledForegroundColor: (light ? const Color(0xFF1A1A1A) : cInk).withValues(alpha: 0.5),
          padding: const EdgeInsets.symmetric(horizontal: 4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: enabled ? on : null,
        onLongPress: enabled ? long : null,
        child: sub == null
            ? Text(t,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: fs, fontWeight: bold ? FontWeight.w700 : FontWeight.w500))
            : Column(mainAxisSize: MainAxisSize.min, children: [
                Text(t, style: TextStyle(fontSize: fs - 2, fontWeight: bold ? FontWeight.w700 : FontWeight.w500, height: 1.1)),
                Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, height: 1.1)),
              ]),
      ),
    );
  }

  Widget _settings(bool on) {
    Widget arrow(IconData i, String id) => SizedBox(
          height: 48,
          child: FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: cKey,
                foregroundColor: cInk,
                disabledBackgroundColor: cKey.withValues(alpha: 0.35),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            onPressed: on ? () {} : null,
            child: Icon(i, size: 28),
          ),
        );
    Widget arrowR(IconData i, String id) => Listener(
          onPointerDown: on ? (_) => _repStart(id) : null,
          onPointerUp: (_) => _repStop(),
          onPointerCancel: (_) => _repStop(),
          child: arrow(i, id),
        );
    // 가운데 OK: 둥근 버튼, 지름 59 (기존 48 + 3mm)
    final ok = SizedBox(
      width: 59,
      height: 59,
      child: FilledButton(
        style: FilledButton.styleFrom(
            backgroundColor: cKey,
            foregroundColor: cInk,
            disabledBackgroundColor: cKey.withValues(alpha: 0.35),
            padding: EdgeInsets.zero,
            shape: const CircleBorder()),
        onPressed: on ? () => _press(_p.keys['ok']!) : null,
        child: const Text('OK', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      ),
    );
    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      Expanded(
          flex: 10,
          child: Column(children: [
            _btn('SET', 'set', enabled: on),
            const SizedBox(height: 8),
            _btn('SHIFT', 'shift', enabled: on),
          ])),
      const SizedBox(width: 10),
      Expanded(
        flex: 16,
        child: Column(children: [
          Row(children: [const Spacer(), Expanded(child: arrowR(Icons.arrow_drop_up, 'up')), const Spacer()]),
          const SizedBox(height: 6),
          Row(children: [
            Expanded(child: arrowR(Icons.arrow_left, 'left')),
            const SizedBox(width: 6),
            Expanded(child: Center(child: ok)),
            const SizedBox(width: 6),
            Expanded(child: arrowR(Icons.arrow_right, 'right')),
          ]),
          const SizedBox(height: 6),
          Row(children: [const Spacer(), Expanded(child: arrowR(Icons.arrow_drop_down, 'down')), const Spacer()]),
        ]),
      ),
      const SizedBox(width: 10),
      Expanded(
          flex: 10,
          child: Column(children: [
            _btn('EXIT', 'exit', enabled: on),
            const SizedBox(height: 8),
            _btn('MUTE', 'mute', enabled: on),
            const SizedBox(height: 8),
            _btn('AL', 'al', enabled: on),
          ])),
    ]);
  }
}

// ---------------------------------------------------------------- 7세그먼트

class SegPainter extends CustomPainter {
  SegPainter(this.f, this.p) : col = gZ25Col;
  final List<int> f;
  final Prof p;
  final String col; // F36: 숫자 색이 바뀌면 다시 그림

  // 60x100 칸 안의 세그먼트 (웹 앱과 같은 모양)
  static Path _h(double y) => Path()
    ..moveTo(10, y)
    ..lineTo(15, y - 5)
    ..lineTo(45, y - 5)
    ..lineTo(50, y)
    ..lineTo(45, y + 5)
    ..lineTo(15, y + 5)
    ..close();
  static Path _v(double x, double y1, double y2) => Path()
    ..moveTo(x, y1)
    ..lineTo(x + 5, y1 + 5)
    ..lineTo(x + 5, y2 - 5)
    ..lineTo(x, y2)
    ..lineTo(x - 5, y2 - 5)
    ..lineTo(x - 5, y1 + 5)
    ..close();
  // a b c d e f g 모양 (비트 번호는 프로필 seg 에서)
  static final List<Path> _shapes = [
    _h(6), _v(54, 7, 49), _v(54, 51, 93), _h(94), _v(6, 51, 93), _v(6, 7, 49), _h(50),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / p.w;
    canvas.scale(k, k);
    Paint onP(Color c) => Paint()..color = c;
    Paint glowP(Color c) => Paint()
      ..color = c.withValues(alpha: 0.6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    final cH = p.rgb ? (palOf(f, 6) ?? p.dig) : p.dig;
    final cM = p.rgb ? (palOf(f, 7) ?? p.dig) : p.dig;
    final off = Paint()..color = p.digOff;
    for (var d = 0; d < p.xs.length; d++) {
      final v = f[p.order[d]];
      final c = d < 2 ? cH : cM;
      final on = onP(c), glow = glowP(c);
      canvas.save();
      canvas.translate(p.xs[d], 8);
      canvas.transform(Float64List.fromList([1, 0, 0, 0, -0.105, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1])); // 기울임
      for (var s = 0; s < 7; s++) {
        final lit = (v >> p.seg[d][s]) & 1 == 1;
        if (lit) canvas.drawPath(_shapes[s], glow);
        canvas.drawPath(_shapes[s], lit ? on : off);
      }
      canvas.restore();
    }
    final on = onP(cM), glow = glowP(cM);
    for (final (x, y, i, m) in p.colons) {
      final lit = i < f.length && (f[i] & m) != 0; // F24: 6바이트 프레임(R05)에도 안전
      if (lit) canvas.drawCircle(Offset(x, y), 6, glow);
      canvas.drawCircle(Offset(x, y), 6, lit ? on : off);
    }
  }

  @override
  bool shouldRepaint(SegPainter old) => old.f != f || old.p != p || old.col != col;
}
