import 'package:app_mercado_livre/models/items.model.dart';
import 'package:app_mercado_livre/store/items.store.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class CartItems extends StatelessWidget {
  const CartItems({super.key});

  @override
  Widget build(BuildContext context) {
    final store = GetIt.I.get<ItemsStore>();

    return ListView.builder(
      itemCount: store.cartItems.length,
      itemBuilder: (context, index) {
        final Item item = store.cartItems[index];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text("$index - ${item.name} - ${item.price}")],
        );
      },
    );
  }
}
