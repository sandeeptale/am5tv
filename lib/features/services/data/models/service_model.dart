import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/service_entity.dart';

part 'service_model.g.dart';

@JsonSerializable()
class ServiceModel extends ServiceEntity {
  const ServiceModel({
    required super.id,
    required super.title,
    required super.description,
    required super.category,
    required super.price,
    required super.discountPercentage,
    required super.rating,
    required super.thumbnail,
    required super.images,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) => _$ServiceModelFromJson(json);
  Map<String, dynamic> toJson() => _$ServiceModelToJson(this);
}
