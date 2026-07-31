part of 'service_detail_cubit.dart';

abstract class ServiceDetailState extends Equatable {
  const ServiceDetailState();

  @override
  List<Object> get props => [];
}

class ServiceDetailInitial extends ServiceDetailState {}

class ServiceDetailLoading extends ServiceDetailState {}

class ServiceDetailLoaded extends ServiceDetailState {
  final ServiceEntity service;

  const ServiceDetailLoaded(this.service);

  @override
  List<Object> get props => [service];
}

class ServiceDetailError extends ServiceDetailState {
  final String message;

  const ServiceDetailError(this.message);

  @override
  List<Object> get props => [message];
}
