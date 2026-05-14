import 'package:get/get.dart';
import 'package:tugas3_tpm/bindings/cart_binding.dart';
import 'package:tugas3_tpm/pages/cart_page.dart';
import 'package:tugas3_tpm/pages/product_page.dart';
import 'package:tugas3_tpm/routes/app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.product,
      page: () => const ProductPage(),
      binding: CartBinding(),
    ),
    GetPage(
      name: Routes.cart,
      page: () => const CartPage(),
      binding: CartBinding(),
    ),
  ];
}
