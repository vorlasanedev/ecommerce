import 'package:ecommerce/providers/cart_provider.dart';
import 'package:ecommerce/screens/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ListTitle extends StatelessWidget {
  const ListTitle({super.key, this.product, this.onTap});
  final dynamic product; // replace 'dynamic' with your 'Product' class
  final void Function()? onTap; // correct style, nullable function

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat("#,##0.00");
    final formattedPrice = formatter.format(product.price);

    final isInCart = context.select<CartProvider, bool>(
      (value) => value.isIncart(product),
    );

    return Container(
      margin: EdgeInsets.only(right: 8),
      width: 150, // item width
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),

              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ProductDetailScreen(product: product),
                    ),
                  );
                },
                child: Image.network(
                  product.imgUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 140,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              product.title,
              style: TextStyle(fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  "\$${formattedPrice}",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              GestureDetector(
                onTap: isInCart ? null : onTap,
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: isInCart ? Colors.green : Colors.grey.shade400,
                  ),
                  child: isInCart
                      ? Icon(Icons.check, color: Colors.white)
                      : Icon(Icons.shopping_cart),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
