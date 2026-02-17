// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'items.store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ItemsStore on ItemsStoreBase, Store {
  late final _$itemsAtom = Atom(name: 'ItemsStoreBase.items', context: context);

  @override
  ObservableList<Item> get items {
    _$itemsAtom.reportRead();
    return super.items;
  }

  @override
  set items(ObservableList<Item> value) {
    _$itemsAtom.reportWrite(value, super.items, () {
      super.items = value;
    });
  }

  late final _$cartItemsAtom = Atom(
    name: 'ItemsStoreBase.cartItems',
    context: context,
  );

  @override
  ObservableList<Item> get cartItems {
    _$cartItemsAtom.reportRead();
    return super.cartItems;
  }

  @override
  set cartItems(ObservableList<Item> value) {
    _$cartItemsAtom.reportWrite(value, super.cartItems, () {
      super.cartItems = value;
    });
  }

  late final _$ItemsStoreBaseActionController = ActionController(
    name: 'ItemsStoreBase',
    context: context,
  );

  @override
  bool addItemsInCart(Item newItem) {
    final _$actionInfo = _$ItemsStoreBaseActionController.startAction(
      name: 'ItemsStoreBase.addItemsInCart',
    );
    try {
      return super.addItemsInCart(newItem);
    } finally {
      _$ItemsStoreBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
items: ${items},
cartItems: ${cartItems}
    ''';
  }
}
