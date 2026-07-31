import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/repositories/cart_repository.dart';

part 'cart_state.dart';

@injectable
class CartCubit extends Cubit<CartState> {
  final CartRepository repository;

  CartCubit(this.repository) : super(CartInitial());

  Future<void> loadCart() async {
    emit(CartLoading());
    final result = await repository.getCartItems();
    result.fold(
      (failure) => emit(CartError(failure.message)),
      (items) => emit(CartLoaded(items)),
    );
  }

  Future<void> addToCart(CartItemEntity item) async {
    await repository.addToCart(item);
    loadCart();
  }

  Future<void> updateQuantity(CartItemEntity item, int newQuantity) async {
    if (newQuantity <= 0) {
      await repository.removeFromCart(item.id);
    } else {
      final updatedItem = item.copyWith(quantity: newQuantity);
      await repository.addToCart(updatedItem);
    }
    loadCart();
  }

  Future<void> removeFromCart(int id) async {
    await repository.removeFromCart(id);
    loadCart();
  }

  Future<void> clearCart() async {
    await repository.clearCart();
    loadCart();
  }
}
