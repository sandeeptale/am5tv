import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/service_entity.dart';
import '../../domain/repositories/service_repository.dart';

part 'service_detail_state.dart';

@injectable
class ServiceDetailCubit extends Cubit<ServiceDetailState> {
  final ServiceRepository repository;

  ServiceDetailCubit(this.repository) : super(ServiceDetailInitial());

  Future<void> fetchServiceDetails(int id) async {
    emit(ServiceDetailLoading());
    final result = await repository.getServiceDetails(id);
    result.fold(
      (failure) => emit(ServiceDetailError(failure.message)),
      (service) => emit(ServiceDetailLoaded(service)),
    );
  }
}
