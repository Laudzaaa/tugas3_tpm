import 'package:flutter/material.dart';

class UsiaPage extends StatefulWidget {
  const UsiaPage({super.key});

  @override
  State<UsiaPage> createState() => _UsiaPageState();
}

class _UsiaPageState extends State<UsiaPage> {
  final TextEditingController _ctrlTanggal = TextEditingController();
  final TextEditingController _ctrlBulan = TextEditingController();
  final TextEditingController _ctrlTahun = TextEditingController();

  String _hasil = '';
  String? _error;

  @override
  void dispose() {
    _ctrlTanggal.dispose();
    _ctrlBulan.dispose();
    _ctrlTahun.dispose();
    super.dispose();
  }

  void _hitung() {
    setState(() {
      _error = null;
      _hasil = '';
    });

    final tanggal = int.tryParse(_ctrlTanggal.text.trim());
    final bulan = int.tryParse(_ctrlBulan.text.trim());
    final tahun = int.tryParse(_ctrlTahun.text.trim());

    if (tanggal == null || bulan == null || tahun == null) {
      setState(() => _error = 'Masukkan tanggal, bulan, dan tahun yang valid!');
      return;
    }

    if (tanggal < 1 || tanggal > 31) {
      setState(() => _error = 'Tanggal harus antara 1-31!');
      return;
    }

    if (bulan < 1 || bulan > 12) {
      setState(() => _error = 'Bulan harus antara 1-12!');
      return;
    }

    if (tahun < 1) {
      setState(() => _error = 'Tahun harus positif!');
      return;
    }

    try {
      final tanggalLahir = DateTime(tahun, bulan, tanggal);

      if (tanggalLahir.year != tahun ||
          tanggalLahir.month != bulan ||
          tanggalLahir.day != tanggal) {
        setState(() => _error = 'Tanggal lahir tidak valid!');
        return;
      }

      final sekarang = DateTime.now();
      if (tanggalLahir.isAfter(sekarang)) {
        setState(() => _error = 'Tanggal lahir tidak boleh di masa depan!');
        return;
      }

      int umurTahun = sekarang.year - tanggalLahir.year;
      int umurBulan = sekarang.month - tanggalLahir.month;
      int umurHari = sekarang.day - tanggalLahir.day;

      if (umurHari < 0) {
        umurBulan -= 1;
        final hariBulanSebelumnya =
            DateTime(sekarang.year, sekarang.month, 0).day;
        umurHari += hariBulanSebelumnya;
      }

      if (umurBulan < 0) {
        umurTahun -= 1;
        umurBulan += 12;
      }

      final selisih = sekarang.difference(tanggalLahir);
      final totalHari = selisih.inDays;
      final totalJam = selisih.inHours;
      final totalMenit = selisih.inMinutes;
      final totalBulan = (umurTahun * 12) + umurBulan;

      setState(() {
        _hasil = 'Tanggal Lahir: $tanggal/$bulan/$tahun\n\n'
            'Usia saat ini: $umurTahun tahun, $umurBulan bulan, $umurHari hari\n\n'
            'Total bulan: $totalBulan\n'
            'Total hari: $totalHari\n'
            'Total jam: $totalJam\n'
            'Total menit: $totalMenit';
      });
    } catch (e) {
      setState(() => _error = 'Error: ${e.toString()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cek Usia'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Masukkan tanggal lahir Anda (DD, MM, YYYY)',
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ctrlTanggal,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Tanggal',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _ctrlBulan,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Bulan',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _ctrlTahun,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Tahun',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _hitung,
              child: const Text('Hitung Usia'),
            ),
            const SizedBox(height: 20),
            if (_error != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Text(
                  _error!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            if (_hasil.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Text(
                  _hasil,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
