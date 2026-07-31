import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/repositories/booking_repository.dart';

part 'booking_state.dart';

@injectable
class BookingCubit extends Cubit<BookingState> {
  final BookingRepository repository;

  BookingCubit(this.repository) : super(BookingInitial());

  Future<void> confirmBooking(BookingEntity booking) async {
    emit(BookingLoading());
    final result = await repository.confirmBooking(booking);
    result.fold(
      (failure) => emit(BookingFailure(failure.message)),
      (bookingId) => emit(BookingSuccessState(bookingId)),
    );
  }
}
