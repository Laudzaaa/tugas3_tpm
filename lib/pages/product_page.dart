import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tugas3_tpm/controllers/cart_controller.dart';
import 'package:tugas3_tpm/models/product_item.dart';
import 'package:tugas3_tpm/routes/app_routes.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  static const List<ProductItem> products = [
    ProductItem(
      name: 'Laptop Aurora',
      description: 'Laptop ringan untuk tugas dan produktivitas.',
      price: 8999000,
      icon: Icons.laptop_mac,
    ),
    ProductItem(
      name: 'Headphone Nova',
      description: 'Audio jernih dengan bantalan yang nyaman.',
      price: 399000,
      icon: Icons.headphones,
    ),
    ProductItem(
      name: 'Smartwatch Pulse',
      description: 'Pantau aktivitas harian dan notifikasi penting.',
      price: 1499000,
      icon: Icons.watch,
    ),
    ProductItem(
      name: 'Mouse Orbit',
      description: 'Mouse nirkabel responsif untuk kerja dan belajar.',
      price: 189000,
      icon: Icons.mouse,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Produk'),
        centerTitle: true,
        actions: [
          Obx(
            () => Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined),
                  onPressed: () => Get.toNamed(Routes.cart),
                ),
                Positioned(
                  right: 10,
                  top: 10,
                  child: cartController.itemCount == 0
                      ? const SizedBox.shrink()
                      : Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${cartController.itemCount}',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade50,
              Colors.white,
            ],
          ),
        ),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: products.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        product.icon,
                        color: Colors.blue.shade800,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            product.description,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Rp${product.price.toStringAsFixed(0)}',
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Colors.blue.shade800,
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                cartController.addProduct(product);
                                Get.snackbar(
                                  'Berhasil',
                                  '${product.name} ditambahkan ke keranjang',
                                  snackPosition: SnackPosition.BOTTOM,
                                  margin: const EdgeInsets.all(16),
                                );
                              },
                              icon: const Icon(Icons.add_shopping_cart),
                              label: const Text('Tambahkan ke Keranjang'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
