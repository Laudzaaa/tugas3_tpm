import 'package:flutter/material.dart';
import 'dart:math';
// Menu: Hitung Luas & Volume Piramid

class HitungPiramidPage extends StatefulWidget {
  const HitungPiramidPage({super.key});

  @override
  _HitungPiramidPageState createState() => _HitungPiramidPageState();
}

class _HitungPiramidPageState extends State<HitungPiramidPage> {
  final TextEditingController _alasController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  String _result = '';

  double? _parsePositive(String text) {
    final value = double.tryParse(text);
    if (value == null || value <= 0) return null;
    return value;
  }

  void _hitungLuas() {
    setState(() {
      final alas = _parsePositive(_alasController.text);
      final tinggi = _parsePositive(_tinggiController.text);
      if (alas == null || tinggi == null) {
        _result = 'Input tidak valid. Masukkan angka yang benar.';
        return;
      }

      // Tinggi sisi segitiga (apotema) dihitung otomatis dengan Pythagoras.
      final sisi = sqrt((alas / 2) * (alas / 2) + tinggi * tinggi);

      // Luas permukaan piramid segiempat: luas alas + 4 * luas segitiga
      final luasAlas = alas * alas;
      final luasSegitiga = (alas * sisi) / 2;
      final luas = luasAlas + 4 * luasSegitiga;
      _result =
          'Tinggi sisi segitiga (otomatis): ${sisi.toStringAsFixed(2)} cm\nLuas permukaan: ${luas.toStringAsFixed(2)} cm²';
    });
  }

  void _hitungVolume() {
    setState(() {
      final alas = _parsePositive(_alasController.text);
      final tinggi = _parsePositive(_tinggiController.text);
      if (alas == null || tinggi == null) {
        _result = 'Input tidak valid. Masukkan angka yang benar.';
        return;
      }
      // Volume piramid segiempat: 1/3 * luas alas * tinggi
      final luasAlas = alas * alas;
      final volume = (1 / 3) * luasAlas * tinggi;
      _result = 'Volume: ${volume.toStringAsFixed(2)} cm³';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hitung Luas & Volume Piramid'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _alasController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Panjang alas (cm)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _tinggiController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Tinggi piramid (cm)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _hitungLuas,
                    child: const Text('Hitung Luas'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _hitungVolume,
                    child: const Text('Hitung Volume'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                _result,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
