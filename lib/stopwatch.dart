// lib/pages/stopwatch_page.dart
import 'dart:async';
import 'package:flutter/material.dart';

class StopwatchPage extends StatefulWidget {
  const StopwatchPage({super.key});

  @override
  _StopwatchPageState createState() => _StopwatchPageState();
}

class _StopwatchPageState extends State<StopwatchPage> {
  late Stopwatch _stopwatch;
  late Timer _timer;
  String _time = '99:59:50,99'; // Ubah nilai awal ke format yang diinginkan
  bool _isRunning = false;
  final List<String> _laps = []; // List untuk menyimpan lap times
  Duration _lastLapTime = Duration.zero; // Waktu lap terakhir
  Duration _offset = Duration.zero; // Offset waktu awal
  static const Duration _maxDuration = Duration(
      hours: 99,
      minutes: 59,
      seconds: 59,
      milliseconds: 990); // Batas maksimal 99:59:59,99

  @override
  void initState() {
    super.initState();
    _stopwatch = Stopwatch();
    _offset = _parseTimeString(_time); // Parse otomatis dari _time
    _timer = Timer.periodic(
        Duration(milliseconds: 10), _updateTime); // Interval lebih cepat
  }

  // Parse string waktu menjadi Duration
  Duration _parseTimeString(String timeString) {
    try {
      final parts = timeString.split(':');
      if (parts.length >= 3) {
        final hours = int.parse(parts[0]);
        final minutes = int.parse(parts[1]);
        final secondsParts = parts[2].split(',');
        final seconds = int.parse(secondsParts[0]);
        final centiseconds =
            secondsParts.length > 1 ? int.parse(secondsParts[1]) : 0;
        return Duration(
          hours: hours,
          minutes: minutes,
          seconds: seconds,
          milliseconds: centiseconds.clamp(0, 99) * 10,
        );
      }
    } catch (e) {
      print('Error parsing time: $e');
    }
    return Duration.zero;
  }

  // Update time setiap 10 milidetik
  void _updateTime(Timer timer) {
    if (_stopwatch.isRunning) {
      final totalDuration = _stopwatch.elapsed + _offset;

      // Jika sudah mencapai batas maksimal, hentikan
      if (totalDuration >= _maxDuration) {
        setState(() {
          _time = _formatDuration(_maxDuration);
          _stopwatch.stop();
          _isRunning = false;
        });
      } else {
        setState(() {
          _time = _formatDuration(totalDuration);
        });
      }
    }
  }

  // Format durasi waktu dengan milidetik
  String _formatDuration(Duration duration) {
    int hours = duration.inHours.clamp(0, 99); // Batasi jam maksimal 99
    int minutes = duration.inMinutes % 60;
    int seconds = duration.inSeconds % 60;
    int milliseconds =
        (duration.inMilliseconds % 1000) ~/ 10; // Ambil 2 digit milidetik
    return '${_pad(hours)}:${_pad(minutes)}:${_pad(seconds)},${_pad(milliseconds)}';
  }

  // Menambahkan angka 0 jika bilangan kurang dari 10
  String _pad(int value) {
    return value.toString().padLeft(2, '0');
  }

  // Mulai atau hentikan stopwatch
  void _toggleStopwatch() {
    setState(() {
      if (_isRunning) {
        _stopwatch.stop();
      } else {
        _stopwatch.start();
      }
      _isRunning = !_isRunning;
    });
  }

  // Tambahkan waktu lap
  void _addLap() {
    setState(() {
      final currentLapTime =
          _stopwatch.elapsed - _lastLapTime; // Hitung selisih waktu lap
      _laps.add(_formatDuration(currentLapTime)); // Tambahkan waktu lap ke list
      _lastLapTime = _stopwatch.elapsed; // Perbarui waktu lap terakhir
    });
  }

  // Reset stopwatch
  void _resetStopwatch() {
    setState(() {
      _stopwatch.stop(); // Hentikan stopwatch
      _stopwatch.reset(); // Reset stopwatch
      _time = '00:00:00,00'; // Set waktu ke format awal
      _offset = Duration.zero; // Reset offset
      _isRunning = false; // Set status ke tidak berjalan
      _laps.clear(); // Hapus semua lap times
      _lastLapTime = Duration.zero; // Reset waktu lap terakhir
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Membatalkan timer saat halaman ditutup
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Stopwatch'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _time,
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _toggleStopwatch,
                  child: Text(_isRunning ? 'Pause' : 'Start'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _isRunning
                      ? _addLap
                      : _resetStopwatch, // Lap saat berjalan, Reset saat berhenti
                  child: Text(_isRunning ? 'Lap' : 'Reset'),
                ),
              ],
            ),
            SizedBox(height: 20),
            if (_laps.isNotEmpty) ...[
              Text(
                'Lap Times:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: _laps.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text('Lap ${index + 1}: ${_laps[index]}'),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
