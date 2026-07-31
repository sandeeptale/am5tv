import 'dart:convert';
import 'package:injectable/injectable.dart';
import '../../../../core/storage/local_storage.dart';
import '../models/cart_item_model.dart';

abstract class CartLocalDataSource {
  List<CartItemModel> getCartItems();
  Future<void> saveCartItem(CartItemModel item);
  Future<void> removeCartItem(int id);
  Future<void> clearCart();
}

@LazySingleton(as: CartLocalDataSource)
class CartLocalDataSourceImpl implements CartLocalDataSource {
  @override
  List<CartItemModel> getCartItems() {
    final box = LocalStorage.cartBox;
    final List<CartItemModel> items = [];
    for (var key in box.keys) {
      final itemJson = box.get(key);
      if (itemJson != null) {
        items.add(CartItemModel.fromJson(json.decode(itemJson)));
      }
    }
    return items;
  }

  @override
  Future<void> saveCartItem(CartItemModel item) async {
    final box = LocalStorage.cartBox;
    await box.put(item.id, json.encode(item.toJson()));
  }

  @override
  Future<void> removeCartItem(int id) async {
    final box = LocalStorage.cartBox;
    await box.delete(id);
  }

  @override
  Future<void> clearCart() async {
    final box = LocalStorage.cartBox;
    await box.clear();
  }
}
