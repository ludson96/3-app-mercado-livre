import 'package:app_mercado_livre/models/items.model.dart';
import 'package:mobx/mobx.dart';

// Include generated file
part 'items.store.g.dart';

// This is the class used by rest of your codebase
class ItemsStore = ItemsStoreBase with _$ItemsStore;

// The store-class
abstract class ItemsStoreBase with Store {
  @observable
  ObservableList<Item> items = ObservableList.of([
    Item(1, "Apple Iphone 11 Pro (128gb) - Preto", 599.99, 60.00),
    Item(2, "Apple Iphone 11 Pro (128gb) - Preto", 1199.98, 120.00),
    Item(3, "Apple Iphone 11 Pro (128gb) - Preto", 1799.97, 180.00),
    Item(4, "Apple Iphone 11 Pro (128gb) - Preto", 2399.96, 240.00),
    Item(5, "Apple Iphone 11 Pro (128gb) - Preto", 2999.95, 300.00),
    Item(6, "Apple Iphone 11 Pro (128gb) - Preto", 3599.94, 360.00),
    Item(7, "Apple Iphone 11 Pro (128gb) - Preto", 4199.93, 420.00),
    Item(8, "Apple Iphone 11 Pro (128gb) - Preto", 4799.92, 480.00),
    Item(9, "Apple Iphone 11 Pro (128gb) - Preto", 5399.91, 540.00),
    Item(10, "Apple Iphone 11 Pro (128gb) - Preto", 5999.90, 600.00),
    Item(11, "Apple Iphone 11 Pro (128gb) - Preto", 6599.89, 660.00),
    Item(12, "Apple Iphone 11 Pro (128gb) - Preto", 7199.88, 720.00),
    Item(13, "Apple Iphone 11 Pro (128gb) - Preto", 7799.87, 780.00),
    Item(14, "Apple Iphone 11 Pro (128gb) - Preto", 8399.86, 840.00),
    Item(15, "Apple Iphone 11 Pro (128gb) - Preto", 8999.85, 900.00),
  ]);

  @observable
  ObservableList<Item> cartItems = ObservableList<Item>();

  @action
  bool addItemsInCart(Item newItem) {
    bool isInCart = false;

    if (!cartItems.any((item) => item.id == newItem.id)) {
      isInCart = true;
      cartItems.add(newItem);
    }

    return isInCart;
  }
}
