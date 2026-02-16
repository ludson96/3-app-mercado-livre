import 'package:app_mercado_livre/widgets/list_items.widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        title: const SearchBar(
          leading: Icon(Icons.search, color: Colors.grey),
          backgroundColor: WidgetStatePropertyAll(Colors.white),
          constraints: BoxConstraints(minHeight: 35),
          elevation: WidgetStatePropertyAll(0),
          hintText: "Buscar no Mercado Livre",
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: const Badge(
              label: Text('0'),
              child: Icon(Icons.shopping_cart_outlined, color: Colors.black),
            ),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(10),
          child: Padding(
            padding: EdgeInsets.only(bottom: 8, left: 16, right: 8, top: 8),
            child: Row(
              children: [
                Icon(Icons.pin_drop_outlined, color: Colors.black, size: 18),
                SizedBox(width: 5),
                Text("Informe seu cep", style: TextStyle(color: Colors.black)),
                SizedBox(width: 5),
                Icon(Icons.keyboard_arrow_right, size: 24),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.3),
                    spreadRadius: 1,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("15 resultados", style: TextStyle(color: Colors.black)),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Filtrar (2)", style: TextStyle(color: Colors.blue)),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: Colors.blue,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(child: ListItemsWidget()),
          ],
        ),
      ),
    );
  }
}
