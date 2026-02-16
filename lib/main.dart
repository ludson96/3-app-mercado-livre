import 'package:app_mercado_livre/pages/home.page.dart';
import 'package:app_mercado_livre/store/items.store.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

void main() {
  GetIt.I.registerSingleton<ItemsStore>(ItemsStore());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clone app mercado livre',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFFDD835)),
      ),
      home: const HomePage(),
    );
  }
}
