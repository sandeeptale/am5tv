import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../../../core/l10n/app_localizations.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/network_image_widget.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../cart/domain/entities/cart_item_entity.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../domain/entities/service_entity.dart';
import '../cubit/service_detail_cubit.dart';

class ServiceDetailPage extends StatefulWidget {
  final int id;
  const ServiceDetailPage({super.key, required this.id});

  @override
  State<ServiceDetailPage> createState() => _ServiceDetailPageState();
}

class _ServiceDetailPageState extends State<ServiceDetailPage> {
  late final ServiceDetailCubit _cubit;
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _cubit = getIt<ServiceDetailCubit>()..fetchServiceDetails(widget.id);
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(title: const Text('Service Details')),
        body: BlocBuilder<ServiceDetailCubit, ServiceDetailState>(
          builder: (context, state) {
            if (state is ServiceDetailLoading || state is ServiceDetailInitial) {
              return _buildShimmer();
            } else if (state is ServiceDetailError) {
              return ErrorDisplayWidget(
                message: state.message,
                onRetry: () => _cubit.fetchServiceDetails(widget.id),
              );
            } else if (state is ServiceDetailLoaded) {
              final service = state.service;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildImageCarousel(service.images),
                    Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  service.title,
                                  style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber, size: 20.w),
                                  SizedBox(width: 4.w),
                                  Text(service.rating.toString(), style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            service.category.toUpperCase(),
                            style: TextStyle(fontSize: 12.sp, color: Colors.grey, letterSpacing: 1.2),
                          ),
                          SizedBox(height: 16.h),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '\$${service.price.toStringAsFixed(2)}',
                                style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
                              ),
                              SizedBox(width: 8.w),
                              if (service.discountPercentage > 0)
                                Text(
                                  '${service.discountPercentage}% OFF',
                                  style: TextStyle(fontSize: 12.sp, color: Colors.green, fontWeight: FontWeight.bold),
                                ),
                            ],
                          ),
                          SizedBox(height: 24.h),
                          Text(
                            AppLocalizations.of(context)?.translate('description') ?? 'Description',
                            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            service.description,
                            style: TextStyle(fontSize: 14.sp, color: Colors.grey[700], height: 1.5),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
        bottomNavigationBar: BlocBuilder<ServiceDetailCubit, ServiceDetailState>(
          builder: (context, state) {
            if (state is ServiceDetailLoaded) {
              return Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4)),
                  ],
                ),
                child: CustomButton(
                  text: AppLocalizations.of(context)?.translate('add_to_cart') ?? 'Add to Cart',
                  onPressed: () {
                    final cartItem = CartItemEntity(
                      id: state.service.id,
                      title: state.service.title,
                      thumbnail: state.service.thumbnail,
                      price: state.service.price,
                      quantity: 1,
                    );
                    getIt<CartCubit>().addToCart(cartItem);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Added to Cart Successfully!')),
                    );
                    context.pushNamed('cart');
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildImageCarousel(List<String> images) {
    if (images.isEmpty) return const SizedBox.shrink();

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 300.h,
            viewportFraction: 1.0,
            onPageChanged: (index, reason) {
              setState(() {
                _currentImageIndex = index;
              });
            },
          ),
          items: images.map((url) {
            return NetworkImageWidget(
              imageUrl: url,
              width: double.infinity,
              height: 300.h,
              fit: BoxFit.cover,
            );
          }).toList(),
        ),
        Positioned(
          bottom: 16.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: images.asMap().entries.map((entry) {
              return Container(
                width: 8.w,
                height: 8.w,
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentImageIndex == entry.key ? Theme.of(context).primaryColor : Colors.white.withOpacity(0.5),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildShimmer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShimmerLoading(width: double.infinity, height: 300.h),
        Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShimmerLoading(width: 250.w, height: 24.h),
              SizedBox(height: 16.h),
              ShimmerLoading(width: 100.w, height: 24.h),
              SizedBox(height: 24.h),
              ShimmerLoading(width: double.infinity, height: 100.h),
            ],
          ),
        ),
      ],
    );
  }
}
