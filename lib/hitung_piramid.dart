import 'package:flutter/material.dart';
// Menu: Hitung Luas & Volume Piramid

class HitungPiramidPage extends StatefulWidget {
  const HitungPiramidPage({super.key});

  @override
  _HitungPiramidPageState createState() => _HitungPiramidPageState();
}

class _HitungPiramidPageState extends State<HitungPiramidPage> {
  final TextEditingController _alasController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  final TextEditingController _sisiController = TextEditingController();
  String _result = '';

  void _hitungLuas() {
    setState(() {
      final alas = double.tryParse(_alasController.text);
      final sisi = double.tryParse(_sisiController.text);
      if (alas == null || sisi == null) {
        _result = 'Input tidak valid. Masukkan angka yang benar.';
        return;
      }
      // Luas permukaan piramid segiempat: luas alas + 4 * luas segitiga
      final luasAlas = alas * alas;
      final luasSegitiga = (alas * sisi) / 2;
      final luas = luasAlas + 4 * luasSegitiga;
      _result = 'Luas permukaan: $luas';
    });
  }

  void _hitungVolume() {
    setState(() {
      final alas = double.tryParse(_alasController.text);
      final tinggi = double.tryParse(_tinggiController.text);
      if (alas == null || tinggi == null) {
        _result = 'Input tidak valid. Masukkan angka yang benar.';
        return;
      }
      // Volume piramid segiempat: 1/3 * luas alas * tinggi
      final luasAlas = alas * alas;
      final volume = (1 / 3) * luasAlas * tinggi;
      _result = 'Volume: $volume';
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
            const SizedBox(height: 12),
            TextField(
              controller: _sisiController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Tinggi sisi segitiga (cm)',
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
