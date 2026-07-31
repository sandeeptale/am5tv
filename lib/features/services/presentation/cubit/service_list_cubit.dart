import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/service_entity.dart';
import '../../domain/usecases/get_services.dart';
import '../../domain/repositories/service_repository.dart';

part 'service_list_state.dart';

@injectable
class ServiceListCubit extends Cubit<ServiceListState> {
  final GetServices getServices;
  final ServiceRepository repository;

  ServiceListCubit(this.getServices, this.repository) : super(ServiceListInitial());

  int _skip = 0;
  final int _limit = 20;
  bool _hasReachedMax = false;
  List<ServiceEntity> _services = [];

  Future<void> fetchServices({bool isRefresh = false}) async {
    if (isRefresh) {
      _skip = 0;
      _hasReachedMax = false;
      _services = [];
      emit(ServiceListLoading());
    } else {
      if (_hasReachedMax || state is ServiceListLoadingMore) return;
      emit(ServiceListLoadingMore(_services));
    }

    final result = await getServices(GetServicesParams(skip: _skip, limit: _limit));

    result.fold(
      (failure) => emit(ServiceListError(failure.message)),
      (newServices) {
        if (newServices.isEmpty) {
          _hasReachedMax = true;
        } else {
          _skip += _limit;
          _services.addAll(newServices);
        }
        emit(ServiceListLoaded(List.from(_services), hasReachedMax: _hasReachedMax));
      },
    );
  }

  Future<void> searchServices(String query) async {
    if (query.isEmpty) {
      fetchServices(isRefresh: true);
      return;
    }
    emit(ServiceListLoading());
    final result = await repository.searchServices(query);
    result.fold(
      (failure) => emit(ServiceListError(failure.message)),
      (services) {
        _hasReachedMax = true;
        emit(ServiceListLoaded(services, hasReachedMax: true, isSearch: true));
      },
    );
  }
}
