import 'package:flutter/material.dart';

class CartEmpty extends StatelessWidget {
  const CartEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Image.asset("assets/images/cart.png", width: 200, height: 200),
    );
  }
}
