// lib/hitung_jumlah.dart
// Menu: hitung total karakter dan jumlah angka (digit) di dalam input.

import 'package:flutter/material.dart';

class HitungJumlahAngkaPage extends StatefulWidget {
  const HitungJumlahAngkaPage({super.key});

  @override
  _HitungJumlahAngkaPageState createState() => _HitungJumlahAngkaPageState();
}

class _HitungJumlahAngkaPageState extends State<HitungJumlahAngkaPage> {
  final TextEditingController _controller = TextEditingController();
  String _result = '';

  void _countDigits() {
    setState(() {
      final inputText = _controller.text;
      if (inputText.isEmpty) {
        _result = 'Masukkan teks terlebih dahulu.';
        return;
      }

      final totalChars = inputText.length;
      final digitCount = inputText.runes
          .where((r) => r >= 0x30 && r <= 0x39) // '0'..'9'
          .length;

      _result =
          'Total karakter: $totalChars\nJumlah angka (digit): $digitCount';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hitung Jumlah Angka'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextField(
                controller: _controller,
                keyboardType: TextInputType.multiline,
                minLines: 4,
                maxLines: 10,
                scrollPhysics: const BouncingScrollPhysics(),
                decoration: InputDecoration(
                  labelText: 'Masukkan teks atau angka',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _countDigits,
                child: Text('Hitung Jumlah Angka'),
              ),
              SizedBox(height: 20),
              Text(
                _result,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
