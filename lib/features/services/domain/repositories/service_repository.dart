import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/service_entity.dart';

abstract class ServiceRepository {
  Future<Either<Failure, List<ServiceEntity>>> getServices({int skip = 0, int limit = 20});
  Future<Either<Failure, List<ServiceEntity>>> searchServices(String query);
  Future<Either<Failure, ServiceEntity>> getServiceDetails(int id);
}
