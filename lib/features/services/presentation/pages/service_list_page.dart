import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/utils/debouncer.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/network_image_widget.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../domain/entities/service_entity.dart';
import '../cubit/service_list_cubit.dart';

class ServiceListPage extends StatefulWidget {
  const ServiceListPage({super.key});

  @override
  State<ServiceListPage> createState() => _ServiceListPageState();
}

class _ServiceListPageState extends State<ServiceListPage> {
  late final ServiceListCubit _cubit;
  final RefreshController _refreshController = RefreshController(initialRefresh: false);
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(milliseconds: 500);

  @override
  void initState() {
    super.initState();
    _cubit = getIt<ServiceListCubit>()..fetchServices(isRefresh: true);
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _searchController.dispose();
    _cubit.close();
    super.dispose();
  }

  void _onRefresh() async {
    _searchController.clear();
    await _cubit.fetchServices(isRefresh: true);
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    await _cubit.fetchServices();
    _refreshController.loadComplete();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(
          title: Text(AppLocalizations.of(context)?.translate('services') ?? 'Services'),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(60.h),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: AppLocalizations.of(context)?.translate('search_services') ?? 'Search services...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Theme.of(context).cardColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) {
                  _debouncer.run(() {
                    _cubit.searchServices(value);
                  });
                },
              ),
            ),
          ),
        ),
        body: BlocBuilder<ServiceListCubit, ServiceListState>(
          builder: (context, state) {
            if (state is ServiceListInitial || (state is ServiceListLoading && _searchController.text.isEmpty && _cubit.state is! ServiceListLoaded)) {
              return _buildShimmer();
            } else if (state is ServiceListError) {
              return ErrorDisplayWidget(
                message: state.message,
                onRetry: () => _cubit.fetchServices(isRefresh: true),
              );
            } else if (state is ServiceListLoaded || state is ServiceListLoadingMore) {
              List<ServiceEntity> services = [];
              bool hasReachedMax = false;
              if (state is ServiceListLoaded) {
                services = state.services;
                hasReachedMax = state.hasReachedMax;
              } else if (state is ServiceListLoadingMore) {
                services = state.oldServices;
              }

              if (services.isEmpty) {
                return Center(child: Text(AppLocalizations.of(context)?.translate('no_services') ?? 'No services found.'));
              }

              return SmartRefresher(
                controller: _refreshController,
                enablePullDown: true,
                enablePullUp: !hasReachedMax,
                onRefresh: _onRefresh,
                onLoading: _onLoading,
                header: const WaterDropMaterialHeader(),
                child: ListView.separated(
                  padding: EdgeInsets.all(16.w),
                  itemCount: services.length,
                  separatorBuilder: (_, __) => SizedBox(height: 16.h),
                  itemBuilder: (context, index) {
                    final service = services[index];
                    return GestureDetector(
                      onTap: () => context.pushNamed('service_detail', pathParameters: {'id': service.id.toString()}),
                      child: Container(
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
                            NetworkImageWidget(
                              imageUrl: service.thumbnail,
                              width: 80.w,
                              height: 80.w,
                              borderRadius: 8.r,
                            ),
                            SizedBox(width: 16.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    service.title,
                                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    service.category,
                                    style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                                  ),
                                  SizedBox(height: 8.h),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '\$${service.price.toStringAsFixed(2)}',
                                        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700, color: Theme.of(context).primaryColor),
                                      ),
                                      Row(
                                        children: [
                                          Icon(Icons.star, size: 14.w, color: Colors.amber),
                                          SizedBox(width: 4.w),
                                          Text(service.rating.toString(), style: TextStyle(fontSize: 12.sp)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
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

  Widget _buildShimmer() {
    return ListView.separated(
      padding: EdgeInsets.all(16.w),
      itemCount: 6,
      separatorBuilder: (_, __) => SizedBox(height: 16.h),
      itemBuilder: (_, __) => Row(
        children: [
          ShimmerLoading(width: 80.w, height: 80.w, borderRadius: 8),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerLoading(width: 200.w, height: 16.h),
                SizedBox(height: 8.h),
                ShimmerLoading(width: 100.w, height: 12.h),
                SizedBox(height: 16.h),
                ShimmerLoading(width: 60.w, height: 14.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
