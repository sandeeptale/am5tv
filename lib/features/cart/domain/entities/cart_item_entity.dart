import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable {
  final int id;
  final String title;
  final String thumbnail;
  final double price;
  final int quantity;

  const CartItemEntity({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price,
    required this.quantity,
  });

  CartItemEntity copyWith({
    int? id,
    String? title,
    String? thumbnail,
    double? price,
    int? quantity,
  }) {
    return CartItemEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      thumbnail: thumbnail ?? this.thumbnail,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [id, title, thumbnail, price, quantity];
}
