import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/service_entity.dart';
import '../repositories/service_repository.dart';

@lazySingleton
class GetServices implements UseCase<List<ServiceEntity>, GetServicesParams> {
  final ServiceRepository repository;

  GetServices(this.repository);

  @override
  Future<Either<Failure, List<ServiceEntity>>> call(GetServicesParams params) async {
    return await repository.getServices(skip: params.skip, limit: params.limit);
  }
}

class GetServicesParams extends Equatable {
  final int skip;
  final int limit;

  const GetServicesParams({this.skip = 0, this.limit = 20});

  @override
  List<Object> get props => [skip, limit];
}
