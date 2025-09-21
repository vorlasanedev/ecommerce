import 'package:ecommerce/models/product.dart';

class CartItem {
  final Product product;
  int quantity; // Remove 'final' to make it mutable

  CartItem({required this.product, this.quantity = 1});
}
