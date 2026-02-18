import 'package:app_mercado_livre/models/items.model.dart';
import 'package:app_mercado_livre/store/items.store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get_it/get_it.dart';

class ListItemsWidget extends StatelessWidget {
  const ListItemsWidget({super.key});

  void verifyItemsSnack(BuildContext context, bool alreadItem) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    if (alreadItem) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 10),
          padding: EdgeInsets.only(left: 20, bottom: 20),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Produto adicionado!',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () =>
                    ScaffoldMessenger.of(context).hideCurrentSnackBar(),
                child: Icon(Icons.close, color: Colors.black, size: 25),
              ),
            ],
          ),
          backgroundColor: Colors.yellow,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 10),
          padding: EdgeInsets.only(left: 20, bottom: 20),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Produto não adicionado!',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () =>
                    ScaffoldMessenger.of(context).hideCurrentSnackBar(),
                child: Icon(Icons.close, color: Colors.black, size: 25),
              ),
            ],
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = GetIt.I.get<ItemsStore>();

    return ListView.builder(
      itemCount: store.items.length,
      itemBuilder: (context, index) {
        final Item item = store.items[index];

        return Card(
          key: Key("productItem"),
          color: Colors.white,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  margin: EdgeInsets.all(10),
                  color: Colors.grey[300],
                  width: 150,
                  height: 170,
                  alignment: Alignment.center,
                  child: Image.asset(
                    key: Key("productImage"),
                    "assets/images/iphone.png",
                    height: 150,
                    fit: BoxFit.contain,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 10,
                      bottom: 10,
                      right: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.name),
                        Text(
                          "R\$ ${item.price.toStringAsFixed(2)}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text.rich(
                          TextSpan(
                            text: "em",
                            children: [
                              TextSpan(
                                text:
                                    " 10x R\$ ${item.installment.toStringAsFixed(2)} sem juros",
                                style: TextStyle(color: Colors.green),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          "Frete grátis",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          "Disponível em 6 cores",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        const SizedBox(height: 5),
                        RatingBar.builder(
                          initialRating: 0,
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemCount: 5,
                          itemSize: 15.0,
                          itemBuilder: (context, _) =>
                              const Icon(Icons.star, color: Colors.blue),
                          onRatingUpdate: (rating) {},
                        ),
                        const Spacer(),
                        Align(
                          alignment: Alignment.centerRight,
                          child: InkWell(
                            key: Key("addProductToCart"),
                            onTap: () {
                              final alreadItem = store.addItemsInCart(item);
                              verifyItemsSnack(context, alreadItem);
                            },
                            child: Container(
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: Colors.blue),
                                ),
                              ),
                              child: const Text(
                                "Add carrinho",
                                style: TextStyle(
                                  color: Colors.blue,
                                  height: 1.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
