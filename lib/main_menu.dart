// lib/pages/main_menu.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugas3_tpm/hitung_jumlah.dart';
import 'package:tugas3_tpm/hitung_piramid.dart'; // Sekarang menu piramid
import 'package:tugas3_tpm/stopwatch.dart';
import 'package:tugas3_tpm/penjumlahan_pengurangan.dart';
import 'package:tugas3_tpm/usia_page.dart';
import 'package:tugas3_tpm/wetonhari_page.dart';
import 'package:tugas3_tpm/konversitahun_page.dart';
import 'package:tugas3_tpm/routes/app_routes.dart';
import 'jenis_bilangan.dart';

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE3F2FD), Color(0xFF90CAF9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 24),
        children: [
          _buildMenuButton(
            context,
            label: "Produk & Keranjang",
            icon: Icons.shopping_bag_outlined,
            onPressed: () => Get.toNamed(Routes.product),
          ),
          _buildMenuButton(
            context,
            label: "Stopwatch",
            icon: Icons.timer,
            page: StopwatchPage(),
          ),
          _buildMenuButton(
            context,
            label: "Jenis Bilangan",
            icon: Icons.calculate,
            page: JenisBilanganPage(),
          ),
          _buildMenuButton(
            context,
            label: "Penjumlahan & Pengurangan",
            icon: Icons.calculate,
            page: PenjumlahanPenguranganPage(),
          ),
          _buildMenuButton(
            context,
            label: "Hitung Jumlah Angka",
            icon: Icons.calculate,
            page: HitungJumlahAngkaPage(),
          ),
          _buildMenuButton(
            context,
            label: "Hitung Luas & Volume Piramid",
            icon: Icons.account_balance,
            page: HitungPiramidPage(),
          ),
          _buildMenuButton(
            context,
            label: "Cek Usia",
            icon: Icons.cake,
            page: UsiaPage(),
          ),
          _buildMenuButton(
            context,
            label: "Cek Hari & Weton",
            icon: Icons.calendar_today,
            page: WetonHariPage(),
          ),
          _buildMenuButton(
            context,
            label: "Konversi Tahun",
            icon: Icons.swap_horiz,
            page: YearConverterPage(),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context,
      {required String label,
      required IconData icon,
      Widget? page,
      VoidCallback? onPressed}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton.icon(
          onPressed: onPressed ??
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => page!),
                );
              },
          icon: Icon(icon),
          label: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF1565C0),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            side: const BorderSide(color: Color(0xFF1565C0), width: 1.2),
          ),
        ),
      ),
    );
  }
}
