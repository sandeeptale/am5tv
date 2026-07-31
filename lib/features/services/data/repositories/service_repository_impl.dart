import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/storage/local_storage.dart';
import '../../domain/entities/service_entity.dart';
import '../../domain/repositories/service_repository.dart';
import '../datasources/service_remote_datasource.dart';
import '../models/service_model.dart';

@LazySingleton(as: ServiceRepository)
class ServiceRepositoryImpl implements ServiceRepository {
  final ServiceRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ServiceRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ServiceEntity>>> getServices({int skip = 0, int limit = 20}) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteServices = await remoteDataSource.getServices(skip: skip, limit: limit);
        
        // Cache them locally if it's the first page
        if (skip == 0) {
          final jsonList = (remoteServices as List<ServiceModel>).map((e) => e.toJson()).toList();
          LocalStorage.servicesBox.put('cached_services', jsonEncode(jsonList));
        }

        return Right(remoteServices);
      } on ServerException {
        return const Left(ServerFailure());
      }
    } else {
      // Offline support: Fetch from Hive cache
      final cachedStr = LocalStorage.servicesBox.get('cached_services');
      if (cachedStr != null && skip == 0) {
        final List<dynamic> jsonList = jsonDecode(cachedStr);
        final cachedServices = jsonList.map((e) => ServiceModel.fromJson(e)).toList();
        return Right(cachedServices);
      }
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, List<ServiceEntity>>> searchServices(String query) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteServices = await remoteDataSource.searchServices(query);
        return Right(remoteServices);
      } on ServerException {
        return const Left(ServerFailure());
      }
    } else {
      // Offline support: simple filter on cached
      final cachedStr = LocalStorage.servicesBox.get('cached_services');
      if (cachedStr != null) {
        final List<dynamic> jsonList = jsonDecode(cachedStr);
        final cachedServices = jsonList.map((e) => ServiceModel.fromJson(e)).toList();
        final filteredServices = cachedServices.where((s) => s.title.toLowerCase().contains(query.toLowerCase())).toList();
        return Right(filteredServices);
      }
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, ServiceEntity>> getServiceDetails(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteService = await remoteDataSource.getServiceDetails(id);
        return Right(remoteService);
      } on ServerException {
        return const Left(ServerFailure());
      }
    } else {
      // Offline support: search in cached list
      final cachedStr = LocalStorage.servicesBox.get('cached_services');
      if (cachedStr != null) {
        final List<dynamic> jsonList = jsonDecode(cachedStr);
        final cachedServices = jsonList.map((e) => ServiceModel.fromJson(e)).toList();
        try {
          final service = cachedServices.firstWhere((s) => s.id == id);
          return Right(service);
        } catch (e) {
          return const Left(NetworkFailure());
        }
      }
      return const Left(NetworkFailure());
    }
  }
}
