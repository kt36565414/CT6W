// F26: 타이머 부저 소리를 휴대폰으로 내기
//  - 타이머(CT23AC R8~)가 부저를 울릴 때 AA 12 01 cn sum 을 보냄 (cn = 종류<<4 | 횟수)
//  - 종류마다: 본체 소리(기본) / 종소리 / 축하 멜로디 / 휴대폰 파일 / 끔
//  - 휴대폰이 블루투스 스피커·이어폰에 연결돼 있으면 소리는 그쪽으로 나감
import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 소리 종류 (번호 = 펌웨어 cn 의 위 4비트)
class SndKind {
  final int code;
  final String name;
  final String desc;
  final String def; // 기본 선택
  const SndKind(this.code, this.name, this.desc, this.def);
}

const kSndKinds = <SndKind>[
  SndKind(5, '라운드 시작 (인터벌)', '복싱·운동 라운드 시작. 종소리를 많이 씁니다', 'body'),
  SndKind(6, '휴식 시작 (인터벌)', '라운드가 끝나고 휴식으로 바뀔 때', 'body'),
  SndKind(4, '종료 알림', '카운트가 끝났을 때 (MUTE 횟수만큼)', 'body'),
  SndKind(7, '미리 알림 (AL)', '끝나기 전 경고음', 'body'),
  SndKind(13, '숫자 맞추기 성공', '게임 성공 축하음 (게임이 있는 제품)', 'fanfare'),
  SndKind(14, '숫자 맞추기 실패', '게임 실패음 (게임이 있는 제품)', 'body'),
  SndKind(8, 'READY 카운트', '출발 전 9·8·7… 카운트', 'body'),
  SndKind(9, '출발 신호', 'READY 마지막 1, PAPS 출발', 'body'),
  SndKind(2, '시작 (OK)', 'OK 로 출발할 때', 'body'),
  SndKind(3, '정지 (OK)', 'OK 로 멈출 때', 'body'),
  SndKind(11, 'PAPS 단계', 'PAPS 단계가 바뀔 때', 'body'),
  SndKind(12, 'PAPS 왕복', 'PAPS 한 번 왕복마다', 'body'),
  SndKind(10, '설정 확인', '설정 저장 확인음', 'body'),
  SndKind(15, 'LAP 경고', 'LAP 기록이 가득 찼을 때', 'body'),
  SndKind(1, '버튼음', '버튼을 누를 때 (블루투스 스피커는 늦게 날 수 있음)', 'off'),
];

const kSndChoices = <(String, String)>[
  ('body', '본체 소리'),
  ('bell', '복싱 종소리'),
  ('melody', '축하 멜로디 (짧게)'),
  ('fanfare', '축하 팡파르 (길게)'),
  ('file', '휴대폰 파일'),
  ('off', '끔'),
];

class Snd {
  Snd._();
  static final Snd i = Snd._();

  bool on = false; // 휴대폰으로 소리 내기
  bool quiet = false; // F27: 본체 부저 끄기 (블루투스 스피커로만)
  bool loud = false;  // F39: 체육관용 크게 (큰 소리 파일 + 합성음 키우기)
  void Function()? onPingChange; // F27: 설정이 바뀌면 바로 핑 보내기 (main.dart)

  /// F27: 핑 FE = 보통, FD = 화면 + 본체 부저 10초 끔 (4초마다 보내므로 끊기면 10초 뒤 본체 소리 복귀)
  int get pingCode => (on && quiet) ? 0xFD : 0xFE;
  final Map<int, String> choice = {};
  final Map<int, String> fileName = {}; // 화면에 보일 원래 파일 이름
  final List<AudioPlayer> _pl = List.generate(3, (_) => AudioPlayer());
  // F35: 휴대폰 파일 전용 플레이어 + 반복 설정
  final Map<int, bool> repeat = {};           // true = 횟수만큼 반복 (기본 한 번)
  final AudioPlayer _fpl = AudioPlayer();
  // F35: 블루투스 스피커 깨어 있게 - 무음을 계속 흘려 보냄. 쉬고 있던 스피커는 소리의 처음
  // 0.3~0.6초를 잘라 먹어 종 2~3번 중 마지막 1번만 들리거나 축하음 도입이 잘렸음.
  final AudioPlayer _kpl = AudioPlayer();
  bool _kaOn = false;
  int _fileGen = 0;                           // 새 소리가 오면 바뀜 -> 앞 반복 멈춤
  Timer? _fileCap;
  static const int kRepMaxFileMs = 3000;      // 3초 이하 파일만 반복
  static const int kRepTotalMs = 10000;       // 반복해도 최대 10초
  static const int kRepGapMs = 200;           // 반복 사이 0.2초
  int _next = 0;
  String? _dir;
  bool _loaded = false;

  String choiceOf(int code) => choice[code] ?? kSndKinds.firstWhere((k) => k.code == code).def;

  Future<void> load() async {
    if (_loaded) return;
    final p = await SharedPreferences.getInstance();
    on = p.getBool('snd_on') ?? false;
    quiet = p.getBool('snd_quiet') ?? false;
    loud = p.getBool('snd_loud') ?? false;
    for (final k in kSndKinds) {
      final c = p.getString('snd_${k.code}');
      if (c != null) choice[k.code] = c;
      final r = p.getBool('sndr_${k.code}');
      if (r != null) repeat[k.code] = r;
      final f = p.getString('sndn_${k.code}');
      if (f != null) fileName[k.code] = f;
    }
    _dir = (await getApplicationSupportDirectory()).path;
    for (final pl in _pl) {
      await pl.setReleaseMode(ReleaseMode.stop);
    }
    _loaded = true;
    if (on) _keepAlive(true);
  }

  Future<void> setOn(bool v) async {
    on = v;
    (await SharedPreferences.getInstance()).setBool('snd_on', v);
    onPingChange?.call();
    _keepAlive(v);
  }

  Future<void> setLoud(bool v) async {           // F39
    loud = v;
    (await SharedPreferences.getInstance()).setBool('snd_loud', v);
  }

  Future<void> setQuiet(bool v) async {
    quiet = v;
    (await SharedPreferences.getInstance()).setBool('snd_quiet', v);
    onPingChange?.call();
  }

  Future<void> setChoice(int code, String c) async {
    choice[code] = c;
    (await SharedPreferences.getInstance()).setString('snd_$code', c);
  }

  Future<void> _keepAlive(bool want) async {
    if (want == _kaOn || _dir == null) return;
    _kaOn = want;
    try {
      if (!want) {
        await _kpl.stop();
        return;
      }
      final path = '$_dir/silence_1s.wav';
      if (!File(path).existsSync()) await File(path).writeAsBytes(_wav(Float32List(_sr)), flush: true);
      // 다른 앱 음악을 멈추지 않도록 오디오 포커스를 잡지 않음
      await _kpl.setAudioContext(AudioContext(android: AudioContextAndroid(audioFocus: AndroidAudioFocus.none)));
      await _kpl.setReleaseMode(ReleaseMode.loop);
      await _kpl.play(DeviceFileSource(path));
    } catch (_) {}
  }

  Future<void> setRepeat(int code, bool v) async {
    repeat[code] = v;
    (await SharedPreferences.getInstance()).setBool('sndr_$code', v);
  }

  // F35: 재생 중인 휴대폰 파일(반복 포함)을 멈춤
  void _stopFile() {
    _fileGen++;
    _fileCap?.cancel();
    _fileCap = null;
    _fpl.stop().catchError((_) {});
  }

  // F35: 휴대폰 파일 재생. 3초 이하이고 "횟수만큼"이면 n 번 반복 (0.2초 간격, 최대 10초)
  Future<void> _playFile(int code, int n, String path) async {
    final gen = _fileGen;
    try {
      await _fpl.setReleaseMode(ReleaseMode.stop);
      await _fpl.setSource(DeviceFileSource(path));
      final d = await _fpl.getDuration();
      final ms = d?.inMilliseconds ?? 0;
      final k = ((repeat[code] ?? false) && n > 1 && ms > 0 && ms <= kRepMaxFileMs) ? n : 1;
      if (k > 1) {
        _fileCap = Timer(const Duration(milliseconds: kRepTotalMs), () {
          if (gen == _fileGen) _stopFile();
        });
      }
      final t0 = DateTime.now();
      for (var i = 0; i < k; i++) {
        if (gen != _fileGen) return;
        if (i > 0 && DateTime.now().difference(t0).inMilliseconds >= kRepTotalMs) return;
        final done = _fpl.onPlayerComplete.first;
        await _fpl.seek(Duration.zero);
        await _fpl.resume();
        if (k == 1) return;
        await done.timeout(Duration(milliseconds: ms + 1500), onTimeout: () {});
        if (gen != _fileGen) return;
        await Future.delayed(const Duration(milliseconds: kRepGapMs));
      }
    } catch (_) {}
  }

  String _userPath(int code) => '$_dir/user_$code.snd';

  // 휴대폰 파일 고르기 -> 앱 폴더에 복사해 둠 (원본을 지워도 계속 사용)
  Future<bool> pickFile(int code) async {
    await load();
    const group = XTypeGroup(label: '소리 파일', mimeTypes: ['audio/*'], extensions: ['mp3', 'wav', 'm4a', 'ogg', 'aac']);
    final x = await openFile(acceptedTypeGroups: const [group]);
    if (x == null) return false;
    final bytes = await x.readAsBytes();
    await File(_userPath(code)).writeAsBytes(bytes, flush: true);
    fileName[code] = x.name;
    final p = await SharedPreferences.getInstance();
    p.setString('sndn_$code', x.name);
    await setChoice(code, 'file');
    return true;
  }

  // 타이머에서 온 소리 (cn = 종류<<4 | 횟수)
  // F35: 마지막으로 받은 타이머 소리 신호 (확인용, 설정 화면 맨 위에 보임)
  final ValueNotifier<String> lastEvt = ValueNotifier('아직 받은 신호 없음');
  void onTimer(int cn) {
    final c = cn >> 4, n = cn & 0x0F;
    final k = kSndKinds.where((e) => e.code == c);
    final t = DateTime.now();
    lastEvt.value = '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}:${t.second.toString().padLeft(2, '0')}  '
        '${k.isEmpty ? '종류 $c' : k.first.name}  $n회${on ? '' : '  (휴대폰 소리 꺼짐)'}';
    if (!on) return;
    play(cn >> 4, cn & 0x0F);
  }

  Future<void> play(int code, int n, {String? force}) async {
    await load();
    final c = force ?? choiceOf(code);
    if (c == 'off') return;
    _stopFile();                                // F35: 새 소리가 오면 앞 파일 반복은 멈춤
    if (c == 'file' && File(_userPath(code)).existsSync()) {
      await _playFile(code, n, _userPath(code));
      return;
    }
    if (c == 'fanfare') {                       // F32: 흥겨운 축하 팡파르, 도입 1초 + 본곡 (자체 작곡, 13.3초)
      final pl = _pl[_next];
      _next = (_next + 1) % _pl.length;
      try {
        await pl.stop();
        await pl.play(AssetSource(loud ? 'snd/fanfare_party3_loud.mp3' : 'snd/fanfare_party3.mp3'));   // F39
        return;
      } catch (_) {}
    }
    String path;
    if (c == 'file' && File(_userPath(code)).existsSync()) {
      path = _userPath(code);
    } else {
      final kind = c == 'file' ? 'body' : (c == 'fanfare' ? 'melody' : c);
      path = '$_dir/gen3${loud ? 'L' : ''}_${kind}_${code}_$n.wav';   // F39: 크게는 따로 저장
      final f = File(path);
      if (!f.existsSync()) {
        Float32List? s;
        if (kind == 'bell') s = await _bellRec(n < 1 ? 1 : (n > 9 ? 9 : n), loud);
        s ??= _synth(kind, code, n);
        if (loud && kind != 'bell') s = _loudify(s);   // F39: 합성음 키우기 (종소리는 큰 파일 사용)
        await f.writeAsBytes(_wav(s), flush: true);
      }
    }
    final pl = _pl[_next];
    _next = (_next + 1) % _pl.length;
    try {
      await pl.stop();
      await pl.play(DeviceFileSource(path));
    } catch (_) {}
  }

  // ---------------------------------------------------------------- 소리 만들기
  static const int _sr = 22050;

  // 본체 부저 시간표 (ms): [켜짐, 꺼짐] 반복
  static List<(int, int)> _pattern(int code, int n) {
    final k = n < 1 ? 1 : (n > 9 ? 9 : n);
    switch (code) {
      case 1: return [(80, 0)];
      case 2: return [(500, 0)];
      case 3: return [(100, 0)];
      case 4: return List.generate(k, (_) => (1000, 500));
      case 5:
      case 6: return List.generate(k, (_) => (100, 100));
      case 7: return List.generate(3, (_) => (100, 100));
      case 8: return [(100, 0)];
      case 9: return [(1000, 0)];
      case 10: return [(100, 100), (100, 0)];
      case 11: return List.generate(3, (_) => (100, 200));
      case 12: return [(100, 0)];
      case 13: return [for (var r = 0; r < k; r++) ...[(100, 100), (100, 100), (1000, 500)]];
      case 15: return [(200, 200), (200, 0)];
      case 14: return [(600, 0)];
    }
    return [(100, 0)];
  }

  static Float32List _synth(String kind, int code, int n) {
    if (kind == 'bell') return _bell(n < 1 ? 1 : (n > 9 ? 9 : n));
    if (kind == 'melody') return _melody();
    // 본체 소리: 2.7 kHz 부저 느낌 (기본음 + 약한 3배음)
    final pat = _pattern(code, n);
    final total = pat.fold<int>(0, (a, p) => a + p.$1 + p.$2);
    final out = Float32List((total * _sr / 1000).ceil() + 1);
    var pos = 0;
    for (final (onMs, offMs) in pat) {
      final len = (onMs * _sr / 1000).round();
      for (var i = 0; i < len && pos + i < out.length; i++) {
        final t = i / _sr;
        final env = math.min(1.0, math.min(i, len - i) / (_sr * 0.004)); // 4 ms 페이드
        out[pos + i] = (0.8 * math.sin(2 * math.pi * 2700 * t) + 0.15 * math.sin(2 * math.pi * 8100 * t)) * env * 0.9;
      }
      pos += len + (offMs * _sr / 1000).round();
    }
    return out;
  }

  // F29: 실제 복싱 벨 녹음(assets/snd/boxing_bell.wav, 22.05 kHz 16비트 모노)을 n 번 (0.4 초 간격) 겹쳐 만듦
  // F39: 체육관용 크게 - 최대값을 맞추고 부드럽게 눌러(tanh) 평균 음량을 약 2배로
  static Float32List _loudify(Float32List s) {
    var m = 0.0;
    for (final v in s) {
      if (v.abs() > m) m = v.abs();
    }
    if (m < 1e-6) return s;
    const k = 3.0;
    final t = (math.exp(2 * k) - 1) / (math.exp(2 * k) + 1); // tanh(k)
    final out = Float32List(s.length);
    for (var i = 0; i < s.length; i++) {
      final x = k * s[i] / m;
      final e = math.exp(2 * x);
      out[i] = 0.97 * ((e - 1) / (e + 1)) / t;
    }
    return out;
  }

  static final Map<bool, Float32List> _bellPcmC = {};   // F39: 보통 / 크게 녹음
  static Future<Float32List?> _bellRec(int n, [bool loud = false]) async {
    Float32List? bellPcm = _bellPcmC[loud];
    try {
      if (bellPcm == null) {
        final bd = await rootBundle.load(loud ? 'assets/snd/boxing_bell_loud.wav' : 'assets/snd/boxing_bell.wav');
        // 'data' 덩어리 찾기
        var o = 12;
        while (o + 8 <= bd.lengthInBytes) {
          final id = String.fromCharCodes(bd.buffer.asUint8List(bd.offsetInBytes + o, 4));
          final sz = bd.getUint32(o + 4, Endian.little);
          if (id == 'data') {
            final cnt = sz ~/ 2;
            final p = Float32List(cnt);
            for (var i = 0; i < cnt; i++) {
              p[i] = bd.getInt16(o + 8 + i * 2, Endian.little) / 32768.0;
            }
            bellPcm = p;
            _bellPcmC[loud] = p;
            break;
          }
          o += 8 + sz + (sz & 1);
        }
      }
      final p = bellPcm;
      if (p == null) return null;
      final gap = (0.3 * _sr).round();          // F34: 본체 부저처럼 횟수대로 (0.3초 간격)
      final duck = (0.03 * _sr).round();
      final out = Float32List(gap * (n - 1) + p.length);
      for (var s = 0; s < n; s++) {
        final st = s * gap;
        final last = s == n - 1;
        for (var i = 0; i < p.length; i++) {
          var g = 1.0;
          if (!last && i >= gap - duck) {           // 다음 종을 칠 때 앞 종소리를 20%로 줄여 또렷하게
            g = i >= gap ? 0.2 : 1.0 - 0.8 * (i - (gap - duck)) / duck;
          }
          out[st + i] += p[i] * g;
        }
      }
      final g = n > 1 ? 0.85 : 1.0;             // 겹칠 때 찌그러지지 않게
      for (var i = 0; i < out.length; i++) {
        out[i] = math.max(-1.0, math.min(1.0, out[i] * g));
      }
      return out;
    } catch (_) {
      return null;
    }
  }

  // 복싱 종 (녹음을 못 읽을 때 대신): 맑은 금속음, n 번 (0.45 초 간격), 마지막은 길게 울림
  static Float32List _bell(int n) {
    const f0 = 820.0;
    const parts = [(1.0, 1.0, 1.6), (2.76, 0.55, 1.1), (5.40, 0.35, 0.7), (8.93, 0.22, 0.45), (1.5, 0.25, 1.3)];
    final gap = 0.45;
    final dur = gap * (n - 1) + 2.4;
    final out = Float32List((dur * _sr).ceil());
    for (var s = 0; s < n; s++) {
      final st = (s * gap * _sr).round();
      for (var i = 0; st + i < out.length; i++) {
        final t = i / _sr;
        if (t > 2.4) break;
        var v = 0.0;
        for (final (r, a, d) in parts) {
          v += a * math.exp(-t / d * 2.2) * math.sin(2 * math.pi * f0 * r * t);
        }
        final atk = math.min(1.0, i / (_sr * 0.002));
        out[st + i] += v * atk * 0.32;
      }
    }
    for (var i = 0; i < out.length; i++) {
      out[i] = math.max(-1.0, math.min(1.0, out[i]));
    }
    return out;
  }

  // 축하 멜로디 (짧은 팡파르, 자체 작곡)
  static Float32List _melody() {
    const notes = [(523.25, 0.14), (659.25, 0.14), (783.99, 0.14), (1046.5, 0.30), (783.99, 0.14), (1046.5, 0.60)];
    final total = notes.fold<double>(0, (a, b) => a + b.$2) + 0.3;
    final out = Float32List((total * _sr).ceil());
    var pos = 0;
    for (final (f, d) in notes) {
      final len = (d * _sr).round();
      final ring = (len + _sr * 0.25).round();
      for (var i = 0; i < ring && pos + i < out.length; i++) {
        final t = i / _sr;
        final env = math.min(1.0, i / (_sr * 0.006)) * math.exp(-t * 3.0);
        out[pos + i] += (0.6 * math.sin(2 * math.pi * f * t) + 0.25 * math.sin(2 * math.pi * f * 2 * t) + 0.1 * math.sin(2 * math.pi * f * 3 * t)) * env * 0.5;
      }
      pos += len;
    }
    for (var i = 0; i < out.length; i++) {
      out[i] = math.max(-1.0, math.min(1.0, out[i]));
    }
    return out;
  }

  static Uint8List _wav(Float32List s) {
    final n = s.length;
    final b = ByteData(44 + n * 2);
    void str(int o, String v) {
      for (var i = 0; i < v.length; i++) {
        b.setUint8(o + i, v.codeUnitAt(i));
      }
    }
    str(0, 'RIFF');
    b.setUint32(4, 36 + n * 2, Endian.little);
    str(8, 'WAVE');
    str(12, 'fmt ');
    b.setUint32(16, 16, Endian.little);
    b.setUint16(20, 1, Endian.little);
    b.setUint16(22, 1, Endian.little);
    b.setUint32(24, _sr, Endian.little);
    b.setUint32(28, _sr * 2, Endian.little);
    b.setUint16(32, 2, Endian.little);
    b.setUint16(34, 16, Endian.little);
    str(36, 'data');
    b.setUint32(40, n * 2, Endian.little);
    for (var i = 0; i < n; i++) {
      var v = (s[i] * 32767).round();
      if (v > 32767) v = 32767;
      if (v < -32768) v = -32768;
      b.setInt16(44 + i * 2, v, Endian.little);
    }
    return b.buffer.asUint8List();
  }
}

// ---------------------------------------------------------------- 설정 화면
class SoundPage extends StatefulWidget {
  const SoundPage({super.key});
  @override
  State<SoundPage> createState() => _SoundPageState();
}

class _SoundPageState extends State<SoundPage> {
  final s = Snd.i;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    s.load().then((_) {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    const dim = Color(0xFF8B9099);
    return Scaffold(
      appBar: AppBar(title: const Text('부저 소리 (휴대폰)')),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : ListView(padding: const EdgeInsets.fromLTRB(12, 4, 12, 32), children: [
              ValueListenableBuilder<String>(
                valueListenable: s.lastEvt,
                builder: (_, v, __) => Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Text('타이머에서 받은 마지막 소리: $v', style: const TextStyle(color: dim, fontSize: 13)),
                ),
              ),
              SwitchListTile(
                title: const Text('휴대폰으로 부저 소리 내기', style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('타이머 부저가 울릴 때 휴대폰에서도 소리를 냅니다. 블루투스 스피커에 연결돼 있으면 스피커로 나옵니다. (CT23AC R8 이상)',
                    style: TextStyle(color: dim)),
                value: s.on,
                onChanged: (v) async {
                  await s.setOn(v);
                  setState(() {});
                },
              ),
              SwitchListTile(
                title: const Text('본체 부저 끄기 (블루투스 스피커로만)', style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('켜면 타이머 본체 부저는 울리지 않고 휴대폰(블루투스 스피커)에서만 소리가 납니다. 앱이 연결돼 있는 동안만 적용되며, 연결이 끊기면 약 10초 뒤 본체 부저가 다시 울립니다. (CT23AC R11 이상)',
                    style: TextStyle(color: dim)),
                value: s.on && s.quiet,
                onChanged: s.on
                    ? (v) async {
                        await s.setQuiet(v);
                        setState(() {});
                      }
                    : null,
              ),
              SwitchListTile(
                title: const Text('체육관용 크게 (소리 키우기)', style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('시끄러운 체육관·행사장용. 종소리·팡파르는 크게 만든 파일로, 다른 소리도 약 2배로 키워 냅니다. 휴대폰 미디어 볼륨은 최대로 두세요. (휴대폰 파일은 그대로)',
                    style: TextStyle(color: dim)),
                value: s.loud,
                onChanged: (v) async {
                  await s.setLoud(v);
                  setState(() {});
                },
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 4, 16, 10),
                child: Text('소리 크기는 휴대폰 미디어 볼륨을 따릅니다. 블루투스 스피커는 0.1~0.3초 늦게 날 수 있습니다.',
                    style: TextStyle(color: dim, fontSize: 13)),
              ),
              for (final k in kSndKinds) _row(k),
            ]),
    );
  }

  Widget _row(SndKind k) {
    final c = s.choiceOf(k.code);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 8, 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(k.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15))),
            IconButton(
              tooltip: '들어 보기',
              icon: const Icon(Icons.play_circle_outline),
              onPressed: c == 'off' ? null : () => s.play(k.code, k.code == 4 ? 2 : ((c == 'file' && (s.repeat[k.code] ?? false)) ? 3 : 1)),
            ),
          ]),
          Text(k.desc, style: const TextStyle(color: Color(0xFF8B9099), fontSize: 12.5)),
          const SizedBox(height: 6),
          Wrap(spacing: 6, runSpacing: 4, children: [
            for (final (v, label) in kSndChoices)
              ChoiceChip(
                label: Text(v == 'file' && s.fileName[k.code] != null && c == 'file' ? s.fileName[k.code]! : label),
                selected: c == v,
                onSelected: (_) async {
                  if (v == 'file') {
                    final ok = await s.pickFile(k.code);
                    if (!ok && s.fileName[k.code] != null) await s.setChoice(k.code, 'file');
                  } else {
                    await s.setChoice(k.code, v);
                  }
                  if (mounted) setState(() {});
                },
              ),
          ]),
          if (c == 'file' && s.fileName[k.code] != null && k.code != 1 && k.code != 13 && k.code != 14) ...[
            const SizedBox(height: 4),
            Wrap(spacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
              const Text('파일 재생:', style: TextStyle(fontSize: 13)),
              ChoiceChip(
                label: const Text('한 번'),
                selected: !(s.repeat[k.code] ?? false),
                onSelected: (_) async { await s.setRepeat(k.code, false); if (mounted) setState(() {}); },
              ),
              ChoiceChip(
                label: const Text('횟수만큼'),
                selected: s.repeat[k.code] ?? false,
                onSelected: (_) async { await s.setRepeat(k.code, true); if (mounted) setState(() {}); },
              ),
            ]),
            const Text('3초 이하 파일만 반복 (0.2초 간격, 최대 10초). 다음 소리가 오면 멈춥니다.',
                style: TextStyle(color: Color(0xFF8B9099), fontSize: 12)),
          ],
        ]),
      ),
    );
  }
}
