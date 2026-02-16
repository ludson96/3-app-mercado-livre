// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'items.store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ItemsStore on ItemsStoreBase, Store {
  late final _$itemsAtom = Atom(name: 'ItemsStoreBase.items', context: context);

  @override
  List<dynamic> get items {
    _$itemsAtom.reportRead();
    return super.items;
  }

  @override
  set items(List<dynamic> value) {
    _$itemsAtom.reportWrite(value, super.items, () {
      super.items = value;
    });
  }

  @override
  String toString() {
    return '''
items: ${items}
    ''';
  }
}
