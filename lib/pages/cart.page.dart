import 'package:app_mercado_livre/store/items.store.dart';
import 'package:app_mercado_livre/widgets/cart_empty.widget.dart';
import 'package:app_mercado_livre/widgets/cart_items.widget.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = GetIt.I.get<ItemsStore>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Carrinho de compras",
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.yellow,
      ),
      body: Center(child: store.cartItems.isEmpty ? CartEmpty() : CartItems()),
    );
  }
}
