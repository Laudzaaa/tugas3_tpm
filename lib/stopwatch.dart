// lib/pages/stopwatch_page.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class StopwatchPage extends StatefulWidget {
  const StopwatchPage({super.key});

  @override
  _StopwatchPageState createState() => _StopwatchPageState();
}

class _StopwatchPageState extends State<StopwatchPage> {
  late Stopwatch _stopwatch;
  late Timer _timer;
  bool _isRunning = false;

  // Offset = waktu awal yang diset oleh pengguna
  Duration _offset = Duration.zero;

  // Controller untuk input set waktu awal
  final TextEditingController _hhCtrl = TextEditingController(text: '00');
  final TextEditingController _mmCtrl = TextEditingController(text: '00');
  final TextEditingController _ssCtrl = TextEditingController(text: '00');
  final TextEditingController _csCtrl = TextEditingController(text: '00');

  // Lap: menyimpan {lapTime, totalTime}
  final List<Map<String, Duration>> _laps = [];
  Duration _lastLapElapsed = Duration.zero;

  @override
  void initState() {
    super.initState();
    _stopwatch = Stopwatch();
    _timer = Timer.periodic(const Duration(milliseconds: 10), _updateTime);
  }

  @override
  void dispose() {
    _timer.cancel();
    _hhCtrl.dispose();
    _mmCtrl.dispose();
    _ssCtrl.dispose();
    _csCtrl.dispose();
    super.dispose();
  }

  // ── Helpers ─────────────────────────────────────────────────────

  Duration get _currentElapsed {
    return _stopwatch.elapsed + _offset;
  }

  String _formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes % 60;
    final s = d.inSeconds % 60;
    final cs = (d.inMilliseconds % 1000) ~/ 10;
    return '${_pad(h)}:${_pad(m)}:${_pad(s)},${_pad(cs)}';
  }

  String _pad(int v) => v.toString().padLeft(2, '0');

  // Parse field input (clamp sesuai batas masing-masing)
  Duration _parseInputFields() {
    final h = (int.tryParse(_hhCtrl.text) ?? 0).clamp(0, 999999);
    final m = (int.tryParse(_mmCtrl.text) ?? 0).clamp(0, 59);
    final s = (int.tryParse(_ssCtrl.text) ?? 0).clamp(0, 59);
    final cs = (int.tryParse(_csCtrl.text) ?? 0).clamp(0, 99);
    return Duration(hours: h, minutes: m, seconds: s, milliseconds: cs * 10);
  }

  // Sinkronkan field input dari offset saat ini
  void _syncFieldsFromOffset(Duration d) {
    _hhCtrl.text = d.inHours.toString();
    _mmCtrl.text = _pad(d.inMinutes % 60);
    _ssCtrl.text = _pad(d.inSeconds % 60);
    _csCtrl.text = _pad((d.inMilliseconds % 1000) ~/ 10);
  }

  // ── Timer callback ───────────────────────────────────────────────

  void _updateTime(Timer timer) {
    if (_stopwatch.isRunning) {
      setState(() {});
    }
  }

  // ── Aksi tombol ──────────────────────────────────────────────────

  void _toggleStopwatch() {
    setState(() {
      if (_isRunning) {
        _stopwatch.stop();
      } else {
        // Jika belum pernah jalan, baca offset dari input field
        if (_stopwatch.elapsed == Duration.zero) {
          _offset = _parseInputFields();
        }
        _stopwatch.start();
      }
      _isRunning = !_isRunning;
    });
  }

  void _addLap() {
    final total = _currentElapsed;
    final lapTime = total - _lastLapElapsed;
    setState(() {
      _laps.add({'lap': lapTime, 'total': total});
      _lastLapElapsed = total;
    });
  }

  void _resetStopwatch() {
    setState(() {
      _stopwatch
        ..stop()
        ..reset();
      _isRunning = false;
      _laps.clear();
      _lastLapElapsed = Duration.zero;
      _offset = Duration.zero;
      _syncFieldsFromOffset(Duration.zero);
    });
  }

  // ── Highlight lap tercepat / terlambat ───────────────────────────

  int? get _fastestLapIndex {
    if (_laps.length < 2) return null;
    int idx = 0;
    for (int i = 1; i < _laps.length; i++) {
      if (_laps[i]['lap']! < _laps[idx]['lap']!) idx = i;
    }
    return idx;
  }

  int? get _slowestLapIndex {
    if (_laps.length < 2) return null;
    int idx = 0;
    for (int i = 1; i < _laps.length; i++) {
      if (_laps[i]['lap']! > _laps[idx]['lap']!) idx = i;
    }
    return idx;
  }

  // ── Build ────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final fastest = _fastestLapIndex;
    final slowest = _slowestLapIndex;
    final bool neverStarted =
        !_isRunning && _stopwatch.elapsed == Duration.zero;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stopwatch'),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ── Tampilan waktu utama ───────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                _formatDuration(_currentElapsed),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ),

            // ── Set Waktu Awal (hanya aktif sebelum start) ────────
            const SizedBox(height: 20),
            AnimatedOpacity(
              opacity: neverStarted ? 1.0 : 0.4,
              duration: const Duration(milliseconds: 300),
              child: IgnorePointer(
                ignoring: !neverStarted,
                child: Column(
                  children: [
                    const Text(
                      'Set Waktu Awal (JJ:MM:SS,cs)',
                      style: TextStyle(color: Colors.black54, fontSize: 13),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _TimeField(controller: _hhCtrl, label: 'JJ'),
                        _Colon(),
                        _TimeField(controller: _mmCtrl, label: 'MM', max: 59),
                        _Colon(),
                        _TimeField(controller: _ssCtrl, label: 'SS', max: 59),
                        const SizedBox(width: 4),
                        const Text(',',
                            style:
                                TextStyle(color: Colors.black45, fontSize: 24)),
                        const SizedBox(width: 4),
                        _TimeField(controller: _csCtrl, label: 'CS', max: 99),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ── Tombol Start/Pause + Lap/Reset ────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Lap saat jalan, Reset saat berhenti
                  _CircleButton(
                    label: _isRunning ? 'Lap' : 'Reset',
                    onPressed: neverStarted
                        ? null
                        : (_isRunning ? _addLap : _resetStopwatch),
                    backgroundColor: Colors.grey.shade300,
                    textColor: Colors.black87,
                  ),
                  // Start / Pause
                  _CircleButton(
                    label: _isRunning ? 'Pause' : 'Start',
                    onPressed: _toggleStopwatch,
                    backgroundColor: _isRunning
                        ? Colors.red.shade100
                        : Colors.green.shade100,
                    textColor: _isRunning
                        ? Colors.red.shade700
                        : Colors.green.shade700,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            Divider(color: Colors.grey.shade400, thickness: 0.5, height: 0),

            // ── Keterangan kolom lap ───────────────────────────────
            if (_laps.isNotEmpty)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Lap',
                        style: TextStyle(color: Colors.black54, fontSize: 13)),
                    Text('Waktu Lap',
                        style: TextStyle(color: Colors.black54, fontSize: 13)),
                    Text('Total',
                        style: TextStyle(color: Colors.black54, fontSize: 13)),
                  ],
                ),
              ),

            // ── Daftar Lap (terbaru di atas) ───────────────────────
            Expanded(
              child: _laps.isEmpty
                  ? const SizedBox.shrink()
                  : ListView.separated(
                      reverse: true,
                      itemCount: _laps.length,
                      separatorBuilder: (_, __) => Divider(
                          color: Colors.grey.shade400,
                          thickness: 0.3,
                          height: 0),
                      itemBuilder: (context, index) {
                        final lapDuration = _laps[index]['lap']!;
                        final totalDuration = _laps[index]['total']!;
                        final lapNumber = index + 1;

                        Color rowColor = Colors.black87;
                        if (index == fastest) rowColor = Colors.green.shade700;
                        if (index == slowest) rowColor = Colors.red.shade700;

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Lap $lapNumber',
                                  style:
                                      TextStyle(color: rowColor, fontSize: 16)),
                              Text(_formatDuration(lapDuration),
                                  style:
                                      TextStyle(color: rowColor, fontSize: 16)),
                              Text(_formatDuration(totalDuration),
                                  style: TextStyle(
                                      color: rowColor.withOpacity(0.6),
                                      fontSize: 16)),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Widget: field input 2 digit ──────────────────────────────────
class _TimeField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final int? max;

  const _TimeField({
    required this.controller,
    required this.label,
    this.max,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: label == 'JJ' ? 72 : 52,
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.black87, fontSize: 20),
        keyboardType: TextInputType.number,
        maxLength: label == 'JJ' ? 6 : 2,
        decoration: InputDecoration(
          counterText: '',
          labelText: label,
          labelStyle: const TextStyle(color: Colors.black54, fontSize: 11),
          enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.black26)),
          focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.black54)),
        ),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (val) {
          if (max == null) return;
          final n = int.tryParse(val) ?? 0;
          if (n > max!) {
            controller.text = max!.toString().padLeft(2, '0');
            controller.selection = TextSelection.fromPosition(
                TextPosition(offset: controller.text.length));
          }
        },
        onEditingComplete: () {
          if (max == null) {
            controller.text = (int.tryParse(controller.text) ?? 0).toString();
          } else {
            final n = (int.tryParse(controller.text) ?? 0).clamp(0, max!);
            controller.text = n.toString().padLeft(2, '0');
          }
          FocusScope.of(context).nextFocus();
        },
      ),
    );
  }
}

// ── Widget: titik dua pemisah ────────────────────────────────────
class _Colon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: Text(':', style: TextStyle(color: Colors.black45, fontSize: 24)),
    );
  }
}

// ── Widget: tombol bulat ─────────────────────────────────────────
class _CircleButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;

  const _CircleButton({
    required this.label,
    required this.onPressed,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: onPressed == null ? Colors.grey.shade300 : backgroundColor,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: onPressed == null ? Colors.black38 : textColor,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
