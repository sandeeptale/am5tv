import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../domain/entities/booking_entity.dart';
import '../cubit/booking_cubit.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();
  late final BookingCubit _cubit;
  DateTime? _selectedDate;
  String? _selectedTimeSlot;
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _instructionsController = TextEditingController();

  final List<String> _timeSlots = ['09:00 AM', '11:00 AM', '02:00 PM', '04:00 PM', '06:00 PM'];

  @override
  void initState() {
    super.initState();
    _cubit = getIt<BookingCubit>();
  }

  @override
  void dispose() {
    _cubit.close();
    _addressController.dispose();
    _phoneController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  void _submitBooking() {
    if (_formKey.currentState!.validate() && _selectedDate != null && _selectedTimeSlot != null) {
      final booking = BookingEntity(
        date: DateFormat('yyyy-MM-dd').format(_selectedDate!),
        timeSlot: _selectedTimeSlot!,
        address: _addressController.text,
        phone: _phoneController.text,
        instructions: _instructionsController.text,
      );
      _cubit.confirmBooking(booking);
    } else {
      if (_selectedDate == null || _selectedTimeSlot == null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select Date & Time slot')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(title: Text(AppLocalizations.of(context)?.translate('booking_details') ?? 'Booking Details')),
        body: BlocConsumer<BookingCubit, BookingState>(
          listener: (context, state) {
            if (state is BookingSuccessState) {
              getIt<CartCubit>().clearCart();
              context.goNamed('booking_success', pathParameters: {'id': state.bookingId});
            } else if (state is BookingFailure) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppLocalizations.of(context)?.translate('select_date') ?? 'Select Date', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8.h),
                    InkWell(
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now().add(const Duration(days: 1)),
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(const Duration(days: 30)),
                        );
                        if (date != null) setState(() => _selectedDate = date);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _selectedDate == null ? (AppLocalizations.of(context)?.translate('choose_date') ?? 'Choose a date') : DateFormat('MMM dd, yyyy').format(_selectedDate!),
                              style: TextStyle(fontSize: 14.sp),
                            ),
                            const Icon(Icons.calendar_today),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(AppLocalizations.of(context)?.translate('select_time') ?? 'Select Time Slot', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8.h),
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 8.h,
                      children: _timeSlots.map((slot) {
                        final isSelected = _selectedTimeSlot == slot;
                        return ChoiceChip(
                          label: Text(slot),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() => _selectedTimeSlot = selected ? slot : null);
                          },
                          selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 24.h),
                    Text(AppLocalizations.of(context)?.translate('address_details') ?? 'Address Details', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8.h),
                    TextFormField(
                      controller: _addressController,
                      validator: (val) => val == null || val.isEmpty ? 'Address is required' : null,
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)?.translate('full_address') ?? 'Full Address',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
                      ),
                      maxLines: 3,
                    ),
                    SizedBox(height: 16.h),
                    TextFormField(
                      controller: _phoneController,
                      validator: (val) => val == null || val.isEmpty ? 'Phone number is required' : null,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)?.translate('phone_number') ?? 'Phone Number',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    TextFormField(
                      controller: _instructionsController,
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)?.translate('special_instructions') ?? 'Any special instructions? (Optional)',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
                      ),
                      maxLines: 2,
                    ),
                    SizedBox(height: 32.h),
                    CustomButton(
                      text: AppLocalizations.of(context)?.translate('confirm_booking') ?? 'Confirm Booking',
                      isLoading: state is BookingLoading,
                      onPressed: _submitBooking,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
