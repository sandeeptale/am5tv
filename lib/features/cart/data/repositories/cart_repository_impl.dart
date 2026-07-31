import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_datasource.dart';
import '../models/cart_item_model.dart';

@LazySingleton(as: CartRepository)
class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<CartItemEntity>>> getCartItems() async {
    try {
      final items = localDataSource.getCartItems();
      return Right(items);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addToCart(CartItemEntity item) async {
    try {
      final model = CartItemModel.fromEntity(item);
      final existingItems = localDataSource.getCartItems();
      final index = existingItems.indexWhere((e) => e.id == item.id);
      
      if (index >= 0) {
        final updatedModel = CartItemModel(
          id: item.id,
          title: item.title,
          thumbnail: item.thumbnail,
          price: item.price,
          quantity: item.quantity,
        );
        await localDataSource.saveCartItem(updatedModel);
      } else {
        await localDataSource.saveCartItem(model);
      }
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> removeFromCart(int id) async {
    try {
      await localDataSource.removeCartItem(id);
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      await localDataSource.clearCart();
      return const Right(null);
    } catch (e) {
      return const Left(CacheFailure());
    }
  }
}
