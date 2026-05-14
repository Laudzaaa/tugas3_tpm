import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'help_page.dart';

class UsiaPage extends StatefulWidget {
  const UsiaPage({super.key});

  @override
  State<UsiaPage> createState() => _UsiaPageState();
}

class _UsiaPageState extends State<UsiaPage> {
  final TextEditingController _ctrlTanggal = TextEditingController();
  final TextEditingController _ctrlBulan = TextEditingController();
  final TextEditingController _ctrlTahun = TextEditingController();
  int _jamLahir = 0;
  int _menitLahir = 0;

  String _hasil = '';
  String? _error;

  @override
  void dispose() {
    _ctrlTanggal.dispose();
    _ctrlBulan.dispose();
    _ctrlTahun.dispose();
    super.dispose();
  }

  void _showHourPicker() {
    final initialHour = _jamLahir;
    final controller = FixedExtentScrollController(initialItem: initialHour);
    int selectedHour = initialHour;

    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: SizedBox(
            height: 260,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Batal'),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _jamLahir = selectedHour;
                        });
                        Navigator.pop(context);
                      },
                      child: const Text('Pilih'),
                    ),
                  ],
                ),
                Expanded(
                  child: CupertinoPicker(
                    scrollController: controller,
                    itemExtent: 40,
                    onSelectedItemChanged: (index) {
                      selectedHour = index;
                    },
                    children: List.generate(
                      24,
                      (index) => Center(
                        child: Text(index.toString().padLeft(2, '0')),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showMinutePicker() {
    final initialMinute = _menitLahir;
    final controller = FixedExtentScrollController(initialItem: initialMinute);
    int selectedMinute = initialMinute;

    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: SizedBox(
            height: 260,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Batal'),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _menitLahir = selectedMinute;
                        });
                        Navigator.pop(context);
                      },
                      child: const Text('Pilih'),
                    ),
                  ],
                ),
                Expanded(
                  child: CupertinoPicker(
                    scrollController: controller,
                    itemExtent: 40,
                    onSelectedItemChanged: (index) {
                      selectedMinute = index;
                    },
                    children: List.generate(
                      60,
                      (index) => Center(
                        child: Text(index.toString().padLeft(2, '0')),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _hitung() {
    setState(() {
      _error = null;
      _hasil = '';
    });

    final tanggal = int.tryParse(_ctrlTanggal.text.trim());
    final bulan = int.tryParse(_ctrlBulan.text.trim());
    final tahun = int.tryParse(_ctrlTahun.text.trim());
    final jam = _jamLahir;
    final menit = _menitLahir;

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
      final tanggalLahir = DateTime(tahun, bulan, tanggal, jam, menit);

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

      final sekarangMenit = sekarang.hour * 60 + sekarang.minute;
      final lahirMenit = tanggalLahir.hour * 60 + tanggalLahir.minute;
      if (sekarangMenit < lahirMenit) {
        umurHari -= 1;
      }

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
      final totalDetik = selisih.inSeconds;
      final sisaJam = selisih.inHours % 24;
      final sisaMenit = selisih.inMinutes % 60;
      final sisaDetik = selisih.inSeconds % 60;
      final totalBulan = (umurTahun * 12) + umurBulan;

      setState(() {
        _hasil =
            'Tanggal Lahir: $tanggal/$bulan/$tahun pukul ${jam.toString().padLeft(2, '0')}:${menit.toString().padLeft(2, '0')}\n\n'
            'Usia saat ini: $umurTahun tahun, $umurBulan bulan, $umurHari hari, $sisaJam jam, $sisaMenit menit, $sisaDetik detik\n\n'
            'Total bulan: $totalBulan\n'
            'Total hari: $totalHari\n'
            'Total jam: $totalJam\n'
            'Total menit: $totalMenit\n'
            'Total detik: $totalDetik';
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
              'Masukkan tanggal lahir Anda (DD, MM, YYYY) serta jam dan menit lahir',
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
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: _showHourPicker,
                    borderRadius: BorderRadius.circular(10),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Jam Lahir',
                      ),
                      child: Text(_jamLahir.toString().padLeft(2, '0')),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    onTap: _showMinutePicker,
                    borderRadius: BorderRadius.circular(10),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Menit Lahir',
                      ),
                      child: Text(_menitLahir.toString().padLeft(2, '0')),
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
