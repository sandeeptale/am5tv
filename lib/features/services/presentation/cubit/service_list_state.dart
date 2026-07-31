part of 'service_list_cubit.dart';

abstract class ServiceListState extends Equatable {
  const ServiceListState();

  @override
  List<Object> get props => [];
}

class ServiceListInitial extends ServiceListState {}

class ServiceListLoading extends ServiceListState {}

class ServiceListLoadingMore extends ServiceListState {
  final List<ServiceEntity> oldServices;
  const ServiceListLoadingMore(this.oldServices);

  @override
  List<Object> get props => [oldServices];
}

class ServiceListLoaded extends ServiceListState {
  final List<ServiceEntity> services;
  final bool hasReachedMax;
  final bool isSearch;

  const ServiceListLoaded(this.services, {this.hasReachedMax = false, this.isSearch = false});

  @override
  List<Object> get props => [services, hasReachedMax, isSearch];
}

class ServiceListError extends ServiceListState {
  final String message;

  const ServiceListError(this.message);

  @override
  List<Object> get props => [message];
}
