import 'package:flutter/material.dart';
import 'help_page.dart';

class WetonHariPage extends StatefulWidget {
  const WetonHariPage({super.key});

  @override
  State<WetonHariPage> createState() => _WetonHariPageState();
}

class _WetonHariPageState extends State<WetonHariPage> {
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

  void _cek() {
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
      final inputDate = DateTime(tahun, bulan, tanggal);

      if (inputDate.year != tahun ||
          inputDate.month != bulan ||
          inputDate.day != tanggal) {
        setState(() => _error = 'Tanggal tidak valid!');
        return;
      }

      final hariList = [
        'Senin',
        'Selasa',
        'Rabu',
        'Kamis',
        'Jumat',
        'Sabtu',
        'Minggu',
      ];
      final wetonList = ['Legi', 'Pahing', 'Pon', 'Wage', 'Kliwon'];

      final hari = hariList[inputDate.weekday - 1];

      // Referensi siklus weton: 1 Jan 1900 dengan offset +2
      final acuan = DateTime(1900, 1, 1);
      final selisihHari = inputDate.difference(acuan).inDays;
      final wetonIndex = ((selisihHari + 2) % 5 + 5) % 5;
      final weton = wetonList[wetonIndex];

      setState(() {
        _hasil = 'Tanggal: $tanggal/$bulan/$tahun\n'
            'Hari: $hari\n'
            'Weton: $weton';
      });
    } catch (e) {
      setState(() => _error = 'Error: ${e.toString()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cek Hari & Weton'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HelpPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Masukkan tanggal dalam format DD, MM, YYYY',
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
              onPressed: _cek,
              child: const Text('Cek Hari & Weton'),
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
            if (_hasil.isNotEmpty)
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
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.6,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
