import 'package:flutter/material.dart';

class CartEmpty extends StatelessWidget {
  const CartEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      "assets/images/cart.png",
      key: Key("imageCart"),
      width: 200,
      height: 200,
    );
  }
}
