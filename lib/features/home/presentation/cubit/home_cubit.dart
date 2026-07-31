import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../services/domain/entities/service_entity.dart';
import '../../../services/domain/usecases/get_services.dart';

part 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetServices getServices;

  HomeCubit(this.getServices) : super(HomeInitial());

  Future<void> fetchHomeData() async {
    emit(HomeLoading());
    final result = await getServices(const GetServicesParams(limit: 6));
    result.fold(
      (failure) => emit(HomeError(failure.message)),
      (services) => emit(HomeLoaded(
        banners: const [
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?q=80&w=2070&auto=format&fit=crop',
          'https://images.unsplash.com/photo-1621905252507-b35492cc74b4?q=80&w=2069&auto=format&fit=crop',
        ],
        categories: const ['AC Repair', 'Cleaning', 'Electrician', 'Salon', 'Plumbing'],
        popularServices: services,
      )),
    );
  }
}
