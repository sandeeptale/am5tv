import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/network_image_widget.dart';
import '../cubit/cart_cubit.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late final CartCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = getIt<CartCubit>()..loadCart();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(title: Text(AppLocalizations.of(context)?.translate('cart') ?? 'Cart')),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartLoading || state is CartInitial) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CartLoaded) {
              if (state.items.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shopping_cart_outlined, size: 80.w, color: Colors.grey),
                      SizedBox(height: 16.h),
                      Text(AppLocalizations.of(context)?.translate('cart_empty') ?? 'Your cart is empty', style: TextStyle(fontSize: 18.sp, color: Colors.grey)),
                    ],
                  ),
                );
              }
              return Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.all(16.w),
                      itemCount: state.items.length,
                      separatorBuilder: (_, __) => SizedBox(height: 16.h),
                      itemBuilder: (context, index) {
                        final item = state.items[index];
                        return Container(
                          padding: EdgeInsets.all(12.w),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(12.r),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2)),
                            ],
                          ),
                          child: Row(
                            children: [
                              NetworkImageWidget(imageUrl: item.thumbnail, width: 80.w, height: 80.w, borderRadius: 8.r),
                              SizedBox(width: 16.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold), maxLines: 2),
                                    SizedBox(height: 8.h),
                                    Text('\$${item.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 14.sp, color: Theme.of(context).primaryColor, fontWeight: FontWeight.w700)),
                                  ],
                                ),
                              ),
                              Column(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                                    onPressed: () => _cubit.removeFromCart(item.id),
                                  ),
                                  Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () => _cubit.updateQuantity(item, item.quantity - 1),
                                        child: Container(
                                          padding: EdgeInsets.all(4.w),
                                          decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey[200]),
                                          child: Icon(Icons.remove, size: 16.w, color: Colors.black87),
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Text(item.quantity.toString(), style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                                      SizedBox(width: 12.w),
                                      GestureDetector(
                                        onTap: () => _cubit.updateQuantity(item, item.quantity + 1),
                                        child: Container(
                                          padding: EdgeInsets.all(4.w),
                                          decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey[200]),
                                          child: Icon(Icons.add, size: 16.w, color: Colors.black87),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  _buildPriceSummary(context, state),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildPriceSummary(BuildContext context, CartLoaded state) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _summaryRow(AppLocalizations.of(context)?.translate('subtotal') ?? 'Subtotal', '\$${state.subtotal.toStringAsFixed(2)}'),
          SizedBox(height: 8.h),
          _summaryRow('GST (18%)', '\$${state.gst.toStringAsFixed(2)}'),
          SizedBox(height: 8.h),
          _summaryRow(AppLocalizations.of(context)?.translate('platform_fee') ?? 'Platform Fee', '\$${state.platformFee.toStringAsFixed(2)}'),
          Divider(height: 32.h),
          _summaryRow(AppLocalizations.of(context)?.translate('grand_total') ?? 'Grand Total', '\$${state.grandTotal.toStringAsFixed(2)}', isBold: true),
          SizedBox(height: 24.h),
          CustomButton(
            text: AppLocalizations.of(context)?.translate('proceed_to_booking') ?? 'Proceed to Booking',
            onPressed: () => context.pushNamed('booking'),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String title, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: isBold ? 18.sp : 14.sp, fontWeight: isBold ? FontWeight.bold : FontWeight.w500, color: isBold ? null : Colors.grey[600])),
        Text(value, style: TextStyle(fontSize: isBold ? 18.sp : 14.sp, fontWeight: isBold ? FontWeight.bold : FontWeight.w600, color: isBold ? null : Colors.grey[800])),
      ],
    );
  }
}
