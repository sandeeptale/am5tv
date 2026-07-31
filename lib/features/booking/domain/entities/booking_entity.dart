import 'package:equatable/equatable.dart';

class BookingEntity extends Equatable {
  final String date;
  final String timeSlot;
  final String address;
  final String phone;
  final String instructions;

  const BookingEntity({
    required this.date,
    required this.timeSlot,
    required this.address,
    required this.phone,
    required this.instructions,
  });

  @override
  List<Object?> get props => [date, timeSlot, address, phone, instructions];
}
