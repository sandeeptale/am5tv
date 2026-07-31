part of 'cart_cubit.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItemEntity> items;

  const CartLoaded(this.items);

  double get subtotal => items.fold<double>(0.0, (sum, item) => sum + (item.price * item.quantity));
  double get gst => subtotal * 0.18;
  double get platformFee => items.isNotEmpty ? 49.0 : 0.0;
  double get grandTotal => subtotal + gst + platformFee;

  @override
  List<Object> get props => [items];
}

class CartError extends CartState {
  final String message;

  const CartError(this.message);

  @override
  List<Object> get props => [message];
}
