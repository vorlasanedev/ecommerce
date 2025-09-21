import 'package:ecommerce/providers/cart_provider.dart';
import 'package:ecommerce/screens/root_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => CartProvider())],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: RootScreen()),
    );
  }
}
