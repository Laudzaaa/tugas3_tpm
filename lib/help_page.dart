// lib/pages/help_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';

class HelpPage extends StatelessWidget {
  // Fungsi untuk logout dan menghapus session
  void _logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  final List<Map<String, dynamic>> helpItems = [
    {
      'title': 'Beranda',
      'steps': [
        'Pilih tab "Beranda" di bagian bawah aplikasi.',
        'Akses fitur seperti Stopwatch, Jenis Bilangan, LBS, dan lainnya.',
        'Klik menu yang ingin digunakan.'
      ]
    },
    {
      'title': 'Daftar Anggota',
      'steps': [
        'Pilih tab "Anggota".',
        'Lihat daftar anggota tim beserta NIM dan foto.'
      ]
    },
    {
      'title': 'Stopwatch',
      'steps': [
        'Buka fitur Stopwatch di halaman Beranda.',
        'Klik tombol Start untuk mulai menghitung waktu.',
        'Gunakan tombol lap untuk membagi waktu beserta lap nya',
        'Gunakan tombol Stop dan Reset untuk mengatur ulang.'
      ]
    },
    {
      'title': 'Jenis Bilangan',
      'steps': [
        'Pilih fitur Jenis Bilangan dari Beranda.',
        'Masukkan angka yang ingin dianalisis.',
        'Sistem akan menampilkan apakah angka tersebut prima, desimal, positif/negatif, atau bilangan cacah.'
      ]
    },
    {
      'title': 'Penjumlahan & Pengurangan',
      'steps': [
        'Pilih fitur Penjumlahan & Pengurangan dari Beranda.',
        'Masukkan dua angka yang ingin dihitung.',
        'Klik tombol "Tambah" atau "Kurang" untuk melihat hasil.'
      ]
    },
    {
      'title': 'Hitung Jumlah Angka',
      'steps': [
        'Pilih fitur Hitung Jumlah Angka dari Beranda.',
        'Masukkan teks atau angka yang ingin dihitung.',
        'Hasil akan ditampilkan dalam total karakter dan jumlah angka.'
      ]
    },
    {
      'title': 'Hitung Luas & Volume Piramid',
      'steps': [
        'Buka fitur Hitung Luas & Volume Piramid dari Beranda.',
        'Masukkan nilai alas, tinggi, dan sisi segitiga.',
        'Klik tombol "Hitung Luas" atau "Hitung Volume" untuk melihat hasil.'
      ]
    },
    {
      'title': 'Cek Usia',
      'steps': [
        'Pilih fitur Cek Usia dari Beranda.',
        'Masukkan tanggal, bulan, dan tahun lahir Anda.',
        'Klik tombol "Hitung Usia" untuk melihat hasil usia dalam tahun, bulan, dan hari.'
      ]
    },
    {
      'title': 'Cek Hari & Weton',
      'steps': [
        'Pilih fitur Cek Hari & Weton dari Beranda.',
        'Masukkan tanggal, bulan, dan tahun yang ingin dicek.',
        'Klik tombol "Cek Hari & Weton" untuk melihat hasil hari dan weton.'
      ]
    },
    {
      'title': 'Konversi Tahun',
      'steps': [
        'Pilih fitur Konversi Tahun dari Beranda.',
        'Masukkan tanggal, bulan, dan tahun Masehi.',
        'Klik tombol "Konversi Tahun" untuk melihat hasil Hijriah dan Saka.'
      ]
    },
  ];

  HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20.0),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE3F2FD), Color(0xFF90CAF9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '📘 Informasi & Panduan Penggunaan',
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1565C0),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: helpItems.length,
                    itemBuilder: (context, index) {
                      final item = helpItems[index];
                      return Card(
                        color: const Color.fromARGB(255, 255, 255, 255),
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ExpansionTile(
                          title: Text(
                            item['title'],
                            style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF1565C0)),
                          ),
                          children: List.generate(
                            item['steps'].length,
                            (i) => ListTile(
                              leading: const Icon(
                                Icons.check_circle_outline,
                                color: Color(0xFF1E88E5),
                              ),
                              title: Text(
                                item['steps'][i],
                                style: GoogleFonts.poppins(fontSize: 14),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => _logout(context),
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text(
                    'Logout',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30.0,
                      vertical: 20.0,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
