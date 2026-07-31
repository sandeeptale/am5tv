import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/service_model.dart';

abstract class ServiceRemoteDataSource {
  Future<List<ServiceModel>> getServices({int skip = 0, int limit = 20});
  Future<List<ServiceModel>> searchServices(String query);
  Future<ServiceModel> getServiceDetails(int id);
}

@LazySingleton(as: ServiceRemoteDataSource)
class ServiceRemoteDataSourceImpl implements ServiceRemoteDataSource {
  final ApiClient apiClient;

  ServiceRemoteDataSourceImpl(this.apiClient);

  @override
  Future<List<ServiceModel>> getServices({int skip = 0, int limit = 20}) async {
    try {
      final response = await apiClient.get('/products', queryParameters: {
        'skip': skip,
        'limit': limit,
      });
      final List results = response.data['products'];
      return results.map((e) => ServiceModel.fromJson(e)).toList();
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<List<ServiceModel>> searchServices(String query) async {
    try {
      final response = await apiClient.get('/products/search', queryParameters: {
        'q': query,
      });
      final List results = response.data['products'];
      return results.map((e) => ServiceModel.fromJson(e)).toList();
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<ServiceModel> getServiceDetails(int id) async {
    try {
      final response = await apiClient.get('/products/$id');
      return ServiceModel.fromJson(response.data);
    } catch (e) {
      throw ServerException();
    }
  }
}
