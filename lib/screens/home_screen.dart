import 'package:ecommerce/models/product.dart';
import 'package:ecommerce/providers/cart_provider.dart';
import 'package:ecommerce/widgets/list_title.dart';
import 'package:ecommerce/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List dummyProducts = [
    Product(
      id: "1",
      title: "Newchoice Womens Collared",
      desc:
          "60% polyester 35% Rayon 5% spandex. Lightweight t-shirt type business casual tops. The material of 3/4 sleeve shirts is very soft, stretchy, comfortable, breathable, lightweight and skin-friendly.",
      imgUrl: "https://m.media-amazon.com/images/I/71amese7swL._AC_SX342_.jpg",
      price: 20023400,
    ),
    Product(
      id: "2",
      title: "PRETTYGARDEN Womens ",
      desc:
          "Fabric: Long sleeve maxi dress for women is made of soft, skin-friendly fabric, comfy for all seasons. Features subtle texture, drapes beautifully. Perfect for elegant, casual, and party wear.",
      imgUrl: "https://m.media-amazon.com/images/I/914W8In19NL._AC_SY445_.jpg",
      price: 500,
    ),
    Product(
      id: "3",
      title: "Under Armour Men's Iso-chill Cap",
      desc:
          "Fitted baseball cap with cooling Iso-Chill fabric. Breathable, lightweight design to keep you cool during sports or casual wear.",
      imgUrl: "https://m.media-amazon.com/images/I/51TikCPz2RL._AC_SX385_.jpg",
      price: 50,
    ),
    Product(
      id: "4",
      title: "Nike Air Max 270 Shoes",
      desc:
          "Latest Nike Air Max 270 sneakers, lightweight, comfy, and stylish. Perfect for running or casual outings.",
      imgUrl:
          "https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/skwgyqrbfzhu6uyeh0gg/AIR+MAX+270.png",
      price: 150,
    ),
    Product(
      id: "5",
      title: "Levi's 501 Original Fit Jeans",
      desc:
          "Classic Levi's 501 jeans with a timeless straight fit. Durable denim, perfect for daily wear.",
      imgUrl:
          "https://levi.co.th/cdn/shop/files/levis-mens-501-original-shrink-to-fit-selvedge-jeans-005013655_1_ON_DA_f0106a2c-7c3b-4fcd-8fd4-662713016cec_3558X2000.progressive.jpg?v=1744345612",
      price: 80,
    ),
    Product(
      id: "6",
      title: "Samsung Galaxy S21 Ultra",
      desc:
          "Samsung Galaxy S21 Ultra with 108MP camera and 5G connectivity. Powerful performance with dynamic AMOLED display.",
      imgUrl:
          "https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-s21-ultra-5g-1.jpg",
      price: 1200,
    ),
    Product(
      id: "7",
      title: "Apple MacBook Pro 16\" ",
      desc:
          "Powerful M1 Pro chip, 16GB RAM, 512GB SSD, and stunning Retina display. Ideal for professionals and creators.",
      imgUrl:
          "https://cdsassets.apple.com/live/SZLF0YNV/images/sp/111932_sp809mbp16touch-space-2019.jpeg",
      price: 2400,
    ),
    Product(
      id: "8",
      title: "Adidas Originals Hoodie",
      desc:
          "Comfortable and stylish Adidas hoodie made from soft cotton blend. Perfect for casual and sportswear.",
      imgUrl:
          "https://img01.ztat.net/article/spp-media-p1/7fa23f846660438dab9134e919d8b561/67cc567b4a81404b857e9b6660dc72d2.jpg?imwidth=762",
      price: 60,
    ),
    Product(
      id: "9",
      title: "Sony WH-1000XM4 Headphones",
      desc:
          "Industry-leading noise cancelling headphones with incredibly clear sound and long battery life.",
      imgUrl:
          "https://d1ncau8tqf99kp.cloudfront.net/converted/106682_original_local_1200x1050_v3_converted.webp",
      price: 350,
    ),
    Product(
      id: "10",
      title: "Fitbit Charge 5",
      desc:
          "Advanced fitness tracker with built-in GPS, Daily Readiness score, and heart rate monitoring.",
      imgUrl: "https://m.media-amazon.com/images/I/51H+QhaPDgL.jpg",
      price: 150,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    //for method call add, delete, update, delete and clear cart
    final cartProvider = context.read<CartProvider>();
    final cartItemCount = context.select<CartProvider, int>(
      (value) => value.itemCount,
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Shopping App"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Badge(
              label: Text(cartItemCount.toString()),
              child: Icon(Icons.notifications),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TitleText(title: "Latest Products"),
                  TitleText(title: "All"),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 150, // height for horizontal list
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: dummyProducts.length,
                  itemBuilder: (context, index) {
                    final product = dummyProducts[index];
                    return ListTitle(
                      product: product,
                      onTap: () {
                        cartProvider.addProductInCart(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Product added to cart"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              // add other vertical content below if needed
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TitleText(title: "All Products"),
                  TitleText(title: "See All"),
                ],
              ),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 250,
                ),
                shrinkWrap: true,
                itemCount: dummyProducts.length,
                itemBuilder: (context, index) {
                  final product = dummyProducts[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: ListTitle(
                      product: product,
                      onTap: () {
                        cartProvider.addProductInCart(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Product added to cart"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
