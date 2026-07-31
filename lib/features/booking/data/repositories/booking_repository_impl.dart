import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/repositories/booking_repository.dart';

@LazySingleton(as: BookingRepository)
class BookingRepositoryImpl implements BookingRepository {
  final NetworkInfo networkInfo;

  BookingRepositoryImpl({required this.networkInfo});

  @override
  Future<Either<Failure, String>> confirmBooking(BookingEntity booking) async {
    // Offline Mocking: Even if offline, we process local bookings
    try {
      await Future.delayed(const Duration(seconds: 2));
      final bookingId = 'BKG-${DateTime.now().millisecondsSinceEpoch}';
      return Right(bookingId);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
