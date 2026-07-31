import 'package:equatable/equatable.dart';

class ServiceEntity extends Equatable {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final String thumbnail;
  final List<String> images;

  const ServiceEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.thumbnail,
    required this.images,
  });

  @override
  List<Object?> get props => [id, title, description, category, price, discountPercentage, rating, thumbnail, images];
}
