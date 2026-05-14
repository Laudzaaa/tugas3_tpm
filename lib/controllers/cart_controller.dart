import 'package:get/get.dart';
import 'package:tugas3_tpm/models/product_item.dart';

class CartController extends GetxController {
  final RxList<ProductItem> cartItems = <ProductItem>[].obs;

  void addProduct(ProductItem product) {
    cartItems.add(product);
  }

  void removeProductAt(int index) {
    cartItems.removeAt(index);
  }

  double get totalPrice {
    return cartItems.fold(0, (total, product) => total + product.price);
  }

  int get itemCount => cartItems.length;
}
