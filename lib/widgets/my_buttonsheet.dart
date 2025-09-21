import 'package:flutter/material.dart';

class MyButtonSheet extends StatelessWidget {
  const MyButtonSheet({
    super.key,
    required this.onCheckoutBtn,
    required this.addToCartBtn,
    required this.btnText,
    this.isCartBtn = false,
  });
  final void Function()? onCheckoutBtn;
  final void Function()? addToCartBtn;
  final String btnText;
  final bool isCartBtn;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: onCheckoutBtn,
            child: Text(
              btnText,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
        ),
        isCartBtn
            ? IconButton(
                onPressed: addToCartBtn,
                icon: const Icon(Icons.favorite),
              )
            : SizedBox.shrink(),
      ],
    );
  }
}
