// CT6W 리모컨 Flutter 앱 F2 (2026-11-29, F1 빌드 오류 수정) - 웹 앱 A5 와 같은 화면/동작
//
// 휴대폰 <-(BLE, Nordic UART)-> ESP32-C3 (B4) <-(UART 9600)-> CT6W (R10)
//   보내기 : AA 0C [IR 리모컨 코드] [0C+코드]      핑 = AA 0C FE 0A
//            AA 09 20 년 월 일 요일 시 분 초 합계   (휴대폰 시각으로 맞추기)
//   받기   : AA 0D 06 [순번] b0..b5 [합계]          LED 로 보낸 6바이트 그대로
//   화면   : 왼쪽부터 b1 b0 : b3 b2
//            세그먼트 bit5=a bit6=b bit0=c bit1=d bit2=e bit4=f bit3=g
//            bit7 : b0 = ':' 위 점(LD5), b3 = ':' 아래 점(LD2),
//                   b5 = F3(LD4), b1 = F4(LD1), b4 = 블루투스(LD6)

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_ble/universal_ble.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

const kNus = '6e400001-b5a3-f393-e0a9-e50e24dcca9e';
const kRx = '6e400002-b5a3-f393-e0a9-e50e24dcca9e'; // 휴대폰 -> 시계 (쓰기)
const kTx = '6e400003-b5a3-f393-e0a9-e50e24dcca9e'; // 시계 -> 휴대폰 (알림)
const kNamePrefix = 'CT6W';
const kAppVersion = 'F2';

// 색
const cBody = Color(0xFF17181B);
const cPanel = Color(0xFF202226);
const cKey = Color(0xFF2C2F35);
const cInk = Color(0xFFEEF0F3);
const cDim = Color(0xFF8B9099);
const cLed = Color(0xFFFF2A1A);
const cLedOff = Color(0xFF241010);
const cBtOn = Color(0xFF3B8CFF);
const cBtOff = Color(0xFF0F1D3A);
const cGo = Color(0xFF1FAE5B);
const cStop = Color(0xFFB8322A);
const cRed = Color(0xFFC8342B);
const cBlue = Color(0xFF2563EB);
const cYellow = Color(0xFFF0C020);
const cWhite = Color(0xFFECEEF1);
const cGreen = Color(0xFF1F9D55);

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
      title: 'CT6W 리모컨',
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
  Timer? _ping, _tick;
  bool _pwrArm = false;
  Timer? _pwrTimer;

  bool get _connected => _link == Link.connected && _rx != null;
  bool get _stale => !_connected || DateTime.now().difference(_lastRx).inMilliseconds > 2500;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _ping = Timer.periodic(const Duration(seconds: 4), (_) {
      if (_connected) _key(0xFE); // 핑: LD6 유지 + 화면 다시 보내기
    });
    _tick = Timer.periodic(const Duration(milliseconds: 500), (_) {
      if (mounted) setState(() {}); // 신호 끊김 표시 갱신
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _start(auto: true));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ping?.cancel();
    _tick?.cancel();
    _pwrTimer?.cancel();
    _connSub?.cancel();
    _valSub?.cancel();
    _scanSub?.cancel();
    WakelockPlus.disable();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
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

  // 찾기: 4초 동안 CT6W-xxxx 를 모음
  Future<List<BleDevice>> _scan() async {
    final found = <String, BleDevice>{};
    _scanSub?.cancel();
    _scanSub = UniversalBle.scanStream.listen((d) {
      final n = d.name ?? '';
      if (n.startsWith(kNamePrefix)) found[d.deviceId] = d;
    });
    try {
      await UniversalBle.startScan(
          scanFilter: ScanFilter(withNamePrefix: [kNamePrefix]));
      await Future.delayed(const Duration(seconds: 4));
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
  Future<void> _start({bool auto = false}) async {
    if (_busy) return;
    _busy = true;
    try {
      if (!await _ready()) return;
      _setStatus('CT6W 찾는 중…', Link.scanning);
      final list = await _scan();
      if (list.isEmpty) {
        _setStatus('CT6W 를 찾지 못했습니다 (시계 어댑터 전원 확인)', Link.idle);
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      final last = prefs.getString('lastId');
      BleDevice? pick;
      for (final d in list) {
        if (d.deviceId == last) pick = d;
      }
      if (pick == null && list.length == 1) pick = list.first;
      if (pick == null) {
        if (auto) {
          _setStatus('연결을 눌러 CT6W 를 고르세요', Link.idle);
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
              title: Text(d.name ?? d.deviceId),
              subtitle: Text(d.deviceId, style: const TextStyle(color: cDim)),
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
    _setStatus('연결 중…', Link.connecting);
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
    _setStatus('연결됨 · ${d.name ?? 'CT6W'}', Link.connected);
    WakelockPlus.enable();
    _key(0xFE); // 핑: 시계가 지금 화면을 바로 보냄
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
      if (_buf[1] != 0x0D || len < 1 || len > 12) {
        _buf.removeAt(0);
        continue;
      }
      final need = len + 5;
      if (_buf.length < need) return;
      var sum = 0;
      for (var i = 1; i < need - 1; i++) {
        sum = (sum + _buf[i]) & 0xFF;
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
    _press(0x00);
  }

  // ---------------------------------------------------------------- 화면

  @override
  Widget build(BuildContext context) {
    final on = _connected;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 32),
              children: [
                _topBar(),
                const SizedBox(height: 10),
                _face(),
                const SizedBox(height: 14),
                Row(children: [
                  Expanded(flex: 14, child: _btn('시작 / 정지', 0x10, bg: cGo, h: 76, fs: 22, bold: true, enabled: on)),
                  const SizedBox(width: 10),
                  Expanded(flex: 10, child: _btn('리셋', 0x01, bg: cStop, h: 76, fs: 22, bold: true, enabled: on)),
                ]),
                _title('모드'),
                _grid(5, [
                  _mode('F1', 0x41, cRed), _mode('F2', 0x42, cBlue), _mode('F3', 0x47, cYellow),
                  _mode('F4', 0x5B, cWhite), _mode('F5', 0x54, cGreen),
                  _mode('F6', 0x55, cGreen), _mode('F7', 0x56, cGreen), _mode('F8', 0x57, cGreen),
                  _mode('F9', 0x50, cGreen), _mode('F10', 0x51, cWhite),
                  _mode('F11', 0x52, cYellow), _mode('F12', 0x53, cWhite), _mode('F0', 0x0D, cKey),
                ], tail: _mode('시계', 0x43, cKey), tailSpan: 2),
                _title('설정'),
                _settings(on),
                const SizedBox(height: 12),
                _fold('숫자 입력', [
                  _grid(5, [
                    for (var n = 1; n <= 9; n++) _btn('$n', 0x01 + n, enabled: on),
                    _btn('0', 0x0B, enabled: on),
                  ]),
                ]),
                const SizedBox(height: 12),
                _fold('기타 기능', [
                  _grid(4, [
                    _btn('SU', 0x48, enabled: on), _btn('SD', 0x49, enabled: on),
                    _btn('＋', 0x4A, enabled: on), _btn('－', 0x4B, enabled: on),
                    _btn('LAP', 0x40, enabled: on), _btn('LAP1', 0x4E, enabled: on),
                    _btn('LAP2', 0x4F, enabled: on), _btn('RECA', 0x0F, enabled: on),
                  ]),
                  const SizedBox(height: 8),
                  Row(children: [
                    Expanded(flex: 2, child: _raw('휴대폰 시각으로 시계 맞추기', _syncTime, enabled: on)),
                    const SizedBox(width: 8),
                    Expanded(child: _raw(_pwrArm ? '한 번 더' : '전원', _power,
                        bg: _pwrArm ? cStop : cKey, enabled: on)),
                  ]),
                ]),
                const SizedBox(height: 14),
                const Text('버튼은 IR 리모컨과 같은 동작을 합니다. 화면은 시계 본체에서 받은 그대로 표시됩니다. (앱 $kAppVersion)',
                    style: TextStyle(fontSize: 13, color: cDim)),
              ],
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
          const Text('CT6W 리모컨', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          Text(_status, style: const TextStyle(fontSize: 14, color: cDim)),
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

  Widget _face() {
    final stale = _stale;
    final f = _frame;
    bool bit7(int i) => (f[i] & 0x80) != 0;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 18, 14, 12),
      decoration: BoxDecoration(color: const Color(0xFF060606), borderRadius: BorderRadius.circular(18)),
      child: Stack(alignment: Alignment.center, children: [
        Opacity(
          opacity: stale ? 0.35 : 1,
          child: Column(children: [
            AspectRatio(aspectRatio: 300 / 112, child: CustomPaint(painter: SegPainter(f))),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              _ind('F3', bit7(5)),
              const SizedBox(width: 22),
              _ind('F4', bit7(1)),
              const SizedBox(width: 22),
              Icon(Icons.bluetooth, size: 20, color: bit7(4) ? cBtOn : cBtOff,
                  shadows: bit7(4) ? const [Shadow(color: cBtOn, blurRadius: 6)] : null),
            ]),
          ]),
        ),
        if (stale)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              _connected ? '시계에서 화면 신호가 오지 않습니다 (어댑터 전원 확인)' : '위쪽 연결을 누르고 CT6W 를 고르세요',
              textAlign: TextAlign.center,
              style: const TextStyle(color: cDim, fontSize: 15),
            ),
          ),
      ]),
    );
  }

  Widget _ind(String t, bool on) => Row(children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
              color: on ? cLed : cLedOff,
              shape: BoxShape.circle,
              boxShadow: on ? const [BoxShadow(color: cLed, blurRadius: 6)] : null),
        ),
        const SizedBox(width: 5),
        Text(t, style: const TextStyle(fontSize: 12, color: Color(0xFF6B6F77))),
      ]);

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

  Widget _mode(String t, int k, Color bg) => _btn(t, k, bg: bg, fs: 17, bold: true, enabled: _connected);

  Widget _btn(String t, int k,
          {Color bg = cKey, double h = 48, double fs = 16, bool bold = false, bool enabled = true}) =>
      _raw(t, () => _press(k), bg: bg, h: h, fs: fs, bold: bold, enabled: enabled);

  Widget _raw(String t, VoidCallback on,
      {Color bg = cKey, double h = 48, double fs = 16, bool bold = false, bool enabled = true}) {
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
        child: Text(t,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: fs, fontWeight: bold ? FontWeight.w700 : FontWeight.w500)),
      ),
    );
  }

  Widget _settings(bool on) {
    Widget arrow(IconData i, int k) => SizedBox(
          height: 48,
          child: FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: cKey,
                foregroundColor: cInk,
                disabledBackgroundColor: cKey.withValues(alpha: 0.35),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            onPressed: on ? () => _press(k) : null,
            child: Icon(i, size: 28),
          ),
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
        onPressed: on ? () => _press(0x10) : null,
        child: const Text('OK', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      ),
    );
    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      Expanded(
          flex: 10,
          child: Column(children: [
            _btn('SET', 0x16, enabled: on),
            const SizedBox(height: 8),
            _btn('SHIFT', 0x44, enabled: on),
          ])),
      const SizedBox(width: 10),
      Expanded(
        flex: 16,
        child: Column(children: [
          Row(children: [const Spacer(), Expanded(child: arrow(Icons.arrow_drop_up, 0x13)), const Spacer()]),
          const SizedBox(height: 6),
          Row(children: [
            Expanded(child: arrow(Icons.arrow_left, 0x11)),
            const SizedBox(width: 6),
            Expanded(child: Center(child: ok)),
            const SizedBox(width: 6),
            Expanded(child: arrow(Icons.arrow_right, 0x12)),
          ]),
          const SizedBox(height: 6),
          Row(children: [const Spacer(), Expanded(child: arrow(Icons.arrow_drop_down, 0x14)), const Spacer()]),
        ]),
      ),
      const SizedBox(width: 10),
      Expanded(
          flex: 10,
          child: Column(children: [
            _btn('EXIT', 0x15, enabled: on),
            const SizedBox(height: 8),
            _btn('MUTE', 0x0C, enabled: on),
            const SizedBox(height: 8),
            _btn('AL', 0x4C, enabled: on),
          ])),
    ]);
  }
}

// ---------------------------------------------------------------- 7세그먼트

class SegPainter extends CustomPainter {
  SegPainter(this.f);
  final List<int> f;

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
  // [비트, 모양]  a=5 b=6 c=0 d=1 e=2 f=4 g=3
  static final List<(int, Path)> _segs = [
    (5, _h(6)),
    (6, _v(54, 7, 49)),
    (0, _v(54, 51, 93)),
    (1, _h(94)),
    (2, _v(6, 51, 93)),
    (4, _v(6, 7, 49)),
    (3, _h(50)),
  ];
  static const _xs = [8.0, 72.0, 170.0, 234.0];

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / 300;
    canvas.scale(k, k);
    final on = Paint()..color = cLed;
    final glow = Paint()
      ..color = cLed.withValues(alpha: 0.6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    final off = Paint()..color = cLedOff;
    final order = [f[1], f[0], f[3], f[2]]; // 화면 왼쪽부터 b1 b0 : b3 b2
    for (var d = 0; d < 4; d++) {
      canvas.save();
      canvas.translate(_xs[d], 8);
      canvas.transform(Float64List.fromList([1, 0, 0, 0, -0.105, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1])); // 기울임
      for (final (bit, path) in _segs) {
        final lit = (order[d] >> bit) & 1 == 1;
        if (lit) canvas.drawPath(path, glow);
        canvas.drawPath(path, lit ? on : off);
      }
      canvas.restore();
    }
    // 가운데 ':' 위 = b0 bit7 (LD5), 아래 = b3 bit7 (LD2)
    void dot(double x, double y, bool lit) {
      if (lit) canvas.drawCircle(Offset(x, y), 6, glow);
      canvas.drawCircle(Offset(x, y), 6, lit ? on : off);
    }

    dot(150, 40, (f[0] & 0x80) != 0);
    dot(146, 76, (f[3] & 0x80) != 0);
  }

  @override
  bool shouldRepaint(SegPainter old) => old.f != f;
}
