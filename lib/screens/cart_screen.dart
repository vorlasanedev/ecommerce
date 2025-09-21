import 'package:ecommerce/models/cart_item.dart';
import 'package:ecommerce/providers/cart_provider.dart';
import 'package:ecommerce/widgets/my_buttonsheet.dart';
import 'package:ecommerce/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final cartItems = context.select<CartProvider, List<CartItem>>(
      (value) => value.items.values.toList(),
    );

    double deliveryPrice = 20;

    return cartItems.isEmpty
        ? Scaffold(
            body: Center(child: TitleText(title: "Your cart is empty!")),
          )
        : Scaffold(
            appBar: AppBar(
              title: Text("All Product in your cart"),
              actions: [
                IconButton(
                  onPressed: () {
                    cartProvider.clearAllCart();
                  },
                  icon: Icon(Icons.delete),
                ),
              ],
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final cartItem = cartItems[index];

                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Dismissible(
                          key: ValueKey(cartItem.product.id),
                          direction: DismissDirection.endToStart,
                          onDismissed: (direction) {
                            cartProvider.removeItem(cartItem.product);
                          },
                          child: ListTile(
                            // leading: Image.network(cartItem.product.imgUrl),
                            title: Text(
                              cartItem.product.title,
                              // "product cart1"* 10000,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            subtitle: Text(
                              '\$ ${cartItem.product.price}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    cartProvider.decreaseQuantity(
                                      cartItem.product,
                                    );
                                  },
                                  icon: Icon(Icons.remove),
                                ),
                                TitleText(title: cartItem.quantity.toString()),
                                IconButton(
                                  onPressed: () {
                                    cartProvider.increaseQuantity(
                                      cartItem.product,
                                    );
                                  },
                                  icon: Icon(Icons.add),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 250),
                ],
              ),
            ),
            bottomSheet: SafeArea(
              child: Padding(
                padding: EdgeInsets.all(25.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TitleText(
                      title: "Total Products: ${cartProvider.itemCount}",
                    ),
                    TitleText(
                      title: "Total QTY: ${cartProvider.totalQuantity}",
                    ),
                    TitleText(
                      title:
                          "All Product Price: \$ ${cartProvider.totalAmount.toStringAsFixed(2)}",
                    ),
                    TitleText(
                      title:
                          "Delivery Price: \$ ${deliveryPrice.toStringAsFixed(2)}",
                    ),
                    Divider(),
                    TitleText(
                      title:
                          "Total Price: \$ ${(cartProvider.totalAmount + deliveryPrice).toStringAsFixed(2)}",
                    ),
                    MyButtonSheet(
                      onCheckoutBtn: () {
                        cartProvider.clearAllCart();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Ordered Successfully")),
                        );
                      },
                      addToCartBtn: () {},
                      btnText: "CheckOut",
                    ),
                  ],
                ),
              ),
            ),
          );
  }
}
