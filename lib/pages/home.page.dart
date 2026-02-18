import 'package:app_mercado_livre/pages/cart.page.dart';
import 'package:app_mercado_livre/store/items.store.dart';
import 'package:app_mercado_livre/widgets/filter_items.widget.dart';
import 'package:app_mercado_livre/widgets/list_items.widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:get_it/get_it.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Simula um delay de 2 segundos como se fosse uma chamada de API
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final store = GetIt.I.get<ItemsStore>();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        title: const SearchBar(
          key: Key("inputSearch"),
          leading: Icon(Icons.search, color: Colors.grey),
          backgroundColor: WidgetStatePropertyAll(Colors.white),
          constraints: BoxConstraints(minHeight: 35),
          elevation: WidgetStatePropertyAll(0),
          hintText: "Buscar no Mercado Livre",
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartPage()),
                );
              },
              child: Observer(
                builder: (_) => Badge(
                  label: Text("${store.cartItems.length}"),
                  child: Icon(
                    Icons.shopping_cart_outlined,
                    color: Colors.black,
                  ),
                ),
              ),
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
                Icon(Icons.arrow_forward_ios, size: 14),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            FilterItems(resultItems: _isLoading ? "0" : "15"),
            _isLoading
                ? Expanded(
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFFDD835),
                      ),
                    ),
                  )
                : Expanded(child: ListItemsWidget()),
          ],
        ),
      ),
    );
  }
}
