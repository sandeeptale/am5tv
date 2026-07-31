part of 'home_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<String> banners;
  final List<String> categories;
  final List<ServiceEntity> popularServices;

  const HomeLoaded({
    required this.banners,
    required this.categories,
    required this.popularServices,
  });

  @override
  List<Object> get props => [banners, categories, popularServices];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
