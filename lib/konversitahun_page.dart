import 'package:flutter/material.dart';

class YearConverterPage extends StatefulWidget {
  const YearConverterPage({super.key});

  @override
  State<YearConverterPage> createState() => _YearConverterPageState();
}

class _YearConverterPageState extends State<YearConverterPage> {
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

  void _konversi() {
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
      final date = DateTime(tahun, bulan, tanggal);

      if (date.year != tahun || date.month != bulan || date.day != tanggal) {
        setState(() => _error = 'Tanggal tidak valid!');
        return;
      }

      final hijri = _gregorianToHijri(date);
      final saka = _gregorianToSakaYear(date);

      setState(() {
        final namabulanHijri = _getNamabulanHijri(hijri[1]);
        _hasil = 'Tanggal Masehi: $tanggal/$bulan/$tahun\n\n'
            'Tahun Masehi: $tahun\n'
            'Tanggal Hijriah: ${hijri[0]} ${namabulanHijri} ${hijri[2]} H\n'
            'Tahun Saka: $saka';
      });
    } catch (e) {
      setState(() => _error = 'Error: ${e.toString()}');
    }
  }

  String _getNamabulanHijri(int bulan) {
    final List<String> namabulanHijri = [
      'Muharram',
      'Safar',
      'Rabi\'ul Awal',
      'Rabi\'ul Akhir',
      'Jumadil Awal',
      'Jumadil Akhir',
      'Rajab',
      'Syaban',
      'Ramadhan',
      'Syawwal',
      'Dzulkaidah',
      'Dzulhijjah',
    ];
    if (bulan >= 1 && bulan <= 12) {
      return namabulanHijri[bulan - 1];
    }
    return '';
  }

  int _gregorianToJdn(int year, int month, int day) {
    final a = (14 - month) ~/ 12;
    final y = year + 4800 - a;
    final m = month + (12 * a) - 3;
    return day +
        ((153 * m + 2) ~/ 5) +
        365 * y +
        y ~/ 4 -
        y ~/ 100 +
        y ~/ 400 -
        32045;
  }

  List<int> _gregorianToHijri(DateTime date) {
    final jd = _gregorianToJdn(date.year, date.month, date.day);
    final l = jd - 1948440 + 10632;
    final n = (l - 1) ~/ 10631;
    var ll = l - 10631 * n + 354;
    final j = ((10985 - ll) ~/ 5316) * ((50 * ll) ~/ 17719) +
        (ll ~/ 5670) * ((43 * ll) ~/ 15238);
    ll = ll -
        ((30 - j) ~/ 15) * ((17719 * j) ~/ 50) -
        (j ~/ 16) * ((15238 * j) ~/ 43) +
        29;
    final month = (24 * ll) ~/ 709;
    final day = ll - (709 * month) ~/ 24;
    final year = 30 * n + j - 30;
    return [day, month, year];
  }

  int _gregorianToSakaYear(DateTime date) {
    final bool beforeSakaNewYear =
        date.month < 3 || (date.month == 3 && date.day < 22);
    return beforeSakaNewYear ? date.year - 79 : date.year - 78;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Konversi Tahun'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Konversi tanggal Masehi ke Hijriah dan Saka',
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
              onPressed: _konversi,
              child: const Text('Konversi Tahun'),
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
                    fontSize: 17,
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
