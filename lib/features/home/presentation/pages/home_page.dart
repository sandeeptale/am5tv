import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/shimmer_loading.dart';
import '../cubit/home_cubit.dart';
import '../widgets/banner_carousel.dart';
import '../widgets/category_grid.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/l10n/locale_cubit.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../widgets/popular_services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeCubit _homeCubit;
  final RefreshController _refreshController = RefreshController(initialRefresh: false);

  @override
  void initState() {
    super.initState();
    _homeCubit = getIt<HomeCubit>()..fetchHomeData();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _homeCubit.close();
    super.dispose();
  }

  void _onRefresh() async {
    await _homeCubit.fetchHomeData();
    _refreshController.refreshCompleted();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _homeCubit,
      child: Scaffold(
        appBar: _buildAppBar(),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
              return _buildLoadingSkeleton();
            } else if (state is HomeError) {
              return ErrorDisplayWidget(
                message: state.message,
                onRetry: () => _homeCubit.fetchHomeData(),
              );
            } else if (state is HomeLoaded) {
              return SmartRefresher(
                controller: _refreshController,
                onRefresh: _onRefresh,
                header: const WaterDropMaterialHeader(),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),
                      BannerCarousel(banners: state.banners),
                      SizedBox(height: 24.h),
                      CategoryGrid(categories: state.categories),
                      SizedBox(height: 24.h),
                      PopularServicesList(services: state.popularServices),
                      SizedBox(height: 32.h),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)?.translate('current_location') ?? 'Current Location', style: TextStyle(fontSize: 12.sp, color: Colors.grey)),
          Row(
            children: [
              Icon(Icons.location_on, size: 16.w, color: Theme.of(context).primaryColor),
              SizedBox(width: 4.w),
              Text(AppLocalizations.of(context)?.translate('location_city') ?? 'San Francisco, CA', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold)),
              const Icon(Icons.arrow_drop_down),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(Theme.of(context).brightness == Brightness.dark ? Icons.light_mode : Icons.dark_mode),
          onPressed: () => context.read<ThemeCubit>().toggleTheme(),
        ),
        PopupMenuButton<String>(
          icon: const Icon(Icons.language),
          onSelected: (code) => context.read<LocaleCubit>().changeLanguage(code),
          itemBuilder: (context) => [
            PopupMenuItem(value: 'en', child: Text(AppLocalizations.of(context)?.translate('english') ?? 'English')),
            PopupMenuItem(value: 'es', child: Text(AppLocalizations.of(context)?.translate('spanish') ?? 'Español')),
            PopupMenuItem(value: 'ar', child: Text(AppLocalizations.of(context)?.translate('arabic') ?? 'العربية')),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.search),
          onPressed: () => context.pushNamed('services'),
        ),
        IconButton(
          icon: const Icon(Icons.shopping_cart),
          onPressed: () => context.pushNamed('cart'),
        ),
      ],
    );
  }

  Widget _buildLoadingSkeleton() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            ShimmerLoading(width: double.infinity, height: 160.h, borderRadius: 16),
            SizedBox(height: 24.h),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 16.w,
                mainAxisSpacing: 16.h,
                childAspectRatio: 0.8,
              ),
              itemCount: 8,
              itemBuilder: (_, __) => Column(
                children: [
                  ShimmerLoading(width: 60.w, height: 60.w, borderRadius: 30),
                  SizedBox(height: 8.h),
                  ShimmerLoading(width: 50.w, height: 10.h),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Align(
              alignment: Alignment.centerLeft,
              child: ShimmerLoading(width: 150.w, height: 20.h),
            ),
            SizedBox(height: 16.h),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  3,
                  (index) => Padding(
                    padding: EdgeInsets.only(right: 16.w),
                    child: ShimmerLoading(width: 160.w, height: 220.h, borderRadius: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
