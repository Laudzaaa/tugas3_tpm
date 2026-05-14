import 'package:flutter/material.dart';
import 'help_page.dart';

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
      final saka = _gregorianToSakaDate(date);

      setState(() {
        final namabulanHijri = _getNamabulanHijri(hijri[1]);
        String sakaStr;
        if (saka != null) {
          final namaSasih = _namaSasih[saka[1] - 1];
          sakaStr = '${saka[0]} $namaSasih ${saka[2]}';
        } else {
          sakaStr = 'Di luar rentang tabel (2006–2028)';
        }
        _hasil = 'Tanggal Masehi: $tanggal/$bulan/$tahun\n\n'
            'Tahun Masehi: $tahun\n'
            'Tanggal Hijriah: ${hijri[0]} ${namabulanHijri} ${hijri[2]} H\n'
            'Tanggal Saka: $sakaStr';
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
    final jd = _gregorianToJdn(date.year, date.month, date.day) - 1;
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

  // Tabel tanggal Nyepi (Tahun Baru Saka 1 Sasih Kadasa) resmi Indonesia
  // Sumber: SKB 3 Menteri & timeanddate.com — tahun Masehi → (bulan, tanggal) Nyepi
  // Karena kalender Saka Bali adalah luni-solar, tanggal tidak bisa dihitung
  // dengan rumus sederhana, sehingga digunakan tabel referensi resmi.
  static const Map<int, List<int>> _nyepiTable = {
    2006: [3, 30], // Saka 1928
    2007: [3, 19], // Saka 1929
    2008: [3,  7], // Saka 1930
    2009: [3, 26], // Saka 1931
    2010: [3, 16], // Saka 1932
    2011: [3,  5], // Saka 1933
    2012: [3, 23], // Saka 1934
    2013: [3, 12], // Saka 1935
    2014: [3, 31], // Saka 1936
    2015: [3, 21], // Saka 1937
    2016: [3,  9], // Saka 1938
    2017: [3, 28], // Saka 1939
    2018: [3, 17], // Saka 1940
    2019: [3,  7], // Saka 1941
    2020: [3, 25], // Saka 1942
    2021: [3, 14], // Saka 1943
    2022: [3,  3], // Saka 1944
    2023: [3, 22], // Saka 1945
    2024: [3, 11], // Saka 1946
    2025: [3, 29], // Saka 1947
    2026: [3, 19], // Saka 1948
    2027: [3,  9], // Saka 1949
    2028: [3, 27], // Saka 1950
  };

  // Nama bulan Saka Bali (Sasih) — berbeda dari Indian National Calendar
  // Tahun Saka Bali dimulai dari Sasih Kadasa (bulan ke-10), bukan Chaitra
  // Urutan sasih: Kasa, Karo, Katelu, Kapat, Kalima, Kanem,
  //               Kapitu, Kawolu, Kasanga, Kadasa, Jyestha, Sadha
  static const List<String> _namaSasih = [
    'Kasa', 'Karo', 'Katelu', 'Kapat', 'Kalima', 'Kanem',
    'Kapitu', 'Kawolu', 'Kasanga', 'Kadasa', 'Jyestha', 'Sadha',
  ];

  List<int>? _gregorianToSakaDate(DateTime date) {
    // Cari tahun Nyepi yang membatasi tahun Saka ini
    // Nyepi tahun G = awal tahun Saka (G - 78)
    // Tanggal sebelum Nyepi tahun G masuk tahun Saka (G - 79)
    final g = date.year;

    // Cari entri Nyepi untuk tahun ini dan tahun sebelumnya
    final nyepiThisYear = _nyepiTable[g];
    final nyepiNextYear = _nyepiTable[g + 1];
    final nyepiPrevYear = _nyepiTable[g - 1];

    // Tentukan Nyepi awal tahun Saka yang berlaku untuk tanggal ini
    DateTime? nyepiStart;
    int sakaYear;

    if (nyepiThisYear != null) {
      final nyepiDate = DateTime(g, nyepiThisYear[0], nyepiThisYear[1]);
      if (!date.isBefore(nyepiDate)) {
        // Tanggal >= Nyepi tahun ini → tahun Saka = g - 78
        nyepiStart = nyepiDate;
        sakaYear = g - 78;
      } else if (nyepiPrevYear != null) {
        // Tanggal < Nyepi tahun ini → tahun Saka = g - 79
        nyepiStart = DateTime(g - 1, nyepiPrevYear[0], nyepiPrevYear[1]);
        sakaYear = g - 79;
      } else {
        return null; // Di luar tabel
      }
    } else if (nyepiPrevYear != null) {
      // Tahun ini tidak ada di tabel, pakai tahun sebelumnya
      nyepiStart = DateTime(g - 1, nyepiPrevYear[0], nyepiPrevYear[1]);
      sakaYear = g - 79;
      // Tapi kalau ada Nyepi tahun berikutnya dan tanggal sudah melewatinya
      // tidak bisa hitung → return null
    } else {
      return null; // Di luar tabel
    }

    // Hitung hari offset sejak Nyepi (hari ke-1 = Nyepi itu sendiri)
    final dayOffset = date.difference(nyepiStart!).inDays;

    // Tentukan akhir tahun Saka ini (hari sebelum Nyepi berikutnya)
    DateTime? nyepiEnd;
    if (nyepiNextYear != null && sakaYear == g - 78) {
      nyepiEnd = DateTime(g + 1, nyepiNextYear[0], nyepiNextYear[1]);
    } else if (nyepiThisYear != null && sakaYear == g - 79) {
      nyepiEnd = DateTime(g, nyepiThisYear[0], nyepiThisYear[1]);
    }

    // Panjang tahun Saka ini dalam hari
    final totalDays = nyepiEnd != null
        ? nyepiEnd.difference(nyepiStart).inDays
        : 354; // fallback

    // Kalender Saka Bali: 12 sasih @ 30 hari, kadang ada sisipan
    // Setiap sasih = 30 hari (29 atau 30 hari berdasarkan fase bulan)
    // Pendekatan: distribusi 30 hari per sasih, sisa di sasih terakhir
    // Sasih dimulai dari Kadasa (sasih ke-10) = bulan ke-1 Saka Bali baru
    // Urutan: Kadasa(1) → Jyestha(2) → Sadha(3) → Kasa(4) → ... → Kasanga(12)
    // Untuk tampilan, kita pakai nomor sasih langsung dari offset

    // Hitung sasih dan tanggal dalam sasih
    // Estimasi: tiap sasih ~29.5 hari (siklus bulan), tapi kita pakai 30 hari
    // untuk penyederhanaan karena tanpa data fase bulan detail
    const int hariPerSasih = 30;
    final sasihIndex = dayOffset ~/ hariPerSasih; // 0-based
    final hariDalamSasih = (dayOffset % hariPerSasih) + 1;

    // Sasih dimulai dari Kadasa (index 9 dalam _namaSasih, 0-based)
    // Kadasa = sasih ke-10 = index 9
    final sasiH = (9 + sasihIndex) % 12; // index dalam _namaSasih

    return [hariDalamSasih, sasiH + 1, sakaYear];
  }

  bool _isGregorianLeapYear(int year) {
    return (year % 4 == 0 && year % 100 != 0) || year % 400 == 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Konversi Tahun'),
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