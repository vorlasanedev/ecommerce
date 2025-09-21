import 'package:ecommerce/providers/cart_provider.dart';
import 'package:ecommerce/screens/cart_screen.dart';
import 'package:ecommerce/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int selectedIndex = 0;

  List pages = [
    HomeScreen(),
    CartScreen(),
    Center(child: Text('Wishlist')),
    Center(child: Text('Profile')),
  ];

  @override
  Widget build(BuildContext context) {
    final cartItemCount = context.select<CartProvider, int>(
      (value) => value.itemCount,
    );
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: "Home"),
          NavigationDestination(
            icon: selectedIndex == 1
                ? Icon(Icons.shopping_cart)
                : Badge(
                    label: Text(cartItemCount.toString()),
                    child: Icon(Icons.shopping_cart),
                  ),
            label: "Cart",
          ),
          NavigationDestination(icon: Icon(Icons.favorite), label: "Wishlist"),
          NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
        ],
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
      ),
      body: pages[selectedIndex],
    );
  }
}
