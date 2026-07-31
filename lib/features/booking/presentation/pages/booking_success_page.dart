import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../../../core/l10n/app_localizations.dart';

class BookingSuccessPage extends StatelessWidget {
  final String bookingId;

  const BookingSuccessPage({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120.w,
                height: 120.w,
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check_circle, color: Colors.green, size: 80.w),
              ),
              SizedBox(height: 32.h),
              Text(
                AppLocalizations.of(context)?.translate('booking_confirmed') ?? 'Booking Confirmed!',
                style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16.h),
              Text(
                AppLocalizations.of(context)?.translate('booking_msg') ?? 'Your service has been successfully booked.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.sp, color: Colors.grey[600]),
              ),
              SizedBox(height: 24.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Column(
                  children: [
                    Text(AppLocalizations.of(context)?.translate('booking_id') ?? 'BOOKING ID', style: TextStyle(fontSize: 12.sp, color: Colors.grey, letterSpacing: 1.2)),
                    SizedBox(height: 4.h),
                    Text(bookingId, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
                  ],
                ),
              ),
              SizedBox(height: 48.h),
              CustomButton(
                text: AppLocalizations.of(context)?.translate('go_home') ?? 'Go to Home',
                onPressed: () => context.goNamed('home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
