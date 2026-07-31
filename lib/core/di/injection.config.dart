import 'package:am5tv/core/di/register_module.dart' as _iX;
import 'package:am5tv/core/network/api_client.dart' as _apiClient;
import 'package:am5tv/core/network/network_info.dart' as _networkInfo;
import 'package:am5tv/features/services/data/datasources/service_remote_datasource.dart' as _serviceRemote;
import 'package:am5tv/features/services/domain/repositories/service_repository.dart' as _serviceRepo;
import 'package:am5tv/features/services/data/repositories/service_repository_impl.dart' as _serviceRepoImpl;
import 'package:am5tv/features/services/domain/usecases/get_services.dart' as _getServices;
import 'package:am5tv/features/home/presentation/cubit/home_cubit.dart' as _homeCubit;
import 'package:am5tv/features/services/presentation/cubit/service_list_cubit.dart' as _serviceListCubit;
import 'package:am5tv/features/services/presentation/cubit/service_detail_cubit.dart' as _serviceDetailCubit;
import 'package:am5tv/features/cart/data/datasources/cart_local_datasource.dart' as _cartLocalDs;
import 'package:am5tv/features/cart/domain/repositories/cart_repository.dart' as _cartRepo;
import 'package:am5tv/features/cart/data/repositories/cart_repository_impl.dart' as _cartRepoImpl;
import 'package:am5tv/features/cart/presentation/cubit/cart_cubit.dart' as _cartCubit;
import 'package:am5tv/features/booking/domain/repositories/booking_repository.dart' as _bookingRepo;
import 'package:am5tv/features/booking/data/repositories/booking_repository_impl.dart' as _bookingRepoImpl;
import 'package:am5tv/features/booking/presentation/cubit/booking_cubit.dart' as _bookingCubit;

import 'package:dio/dio.dart' as _i2;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i3;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart' as _i4;

extension GetItInjectableX on _i1.GetIt {
  _i1.GetIt init({
    String? environment,
    _i3.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i3.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i4.InternetConnection>(
        () => registerModule.internetConnection);
    gh.lazySingleton<_i2.Dio>(() => registerModule.dio);
    gh.lazySingleton<_networkInfo.NetworkInfo>(
        () => _networkInfo.NetworkInfoImpl(gh<_i4.InternetConnection>()));
    gh.lazySingleton<_apiClient.ApiClient>(
        () => _apiClient.ApiClient(gh<_i2.Dio>()));
        
    gh.lazySingleton<_serviceRemote.ServiceRemoteDataSource>(
        () => _serviceRemote.ServiceRemoteDataSourceImpl(gh<_apiClient.ApiClient>()));
        
    gh.lazySingleton<_serviceRepo.ServiceRepository>(
        () => _serviceRepoImpl.ServiceRepositoryImpl(
              remoteDataSource: gh<_serviceRemote.ServiceRemoteDataSource>(),
              networkInfo: gh<_networkInfo.NetworkInfo>(),
            ));
            
    gh.lazySingleton<_getServices.GetServices>(
        () => _getServices.GetServices(gh<_serviceRepo.ServiceRepository>()));
        
    gh.factory<_homeCubit.HomeCubit>(
        () => _homeCubit.HomeCubit(gh<_getServices.GetServices>()));
        
    gh.factory<_serviceListCubit.ServiceListCubit>(
        () => _serviceListCubit.ServiceListCubit(
            gh<_getServices.GetServices>(), gh<_serviceRepo.ServiceRepository>()));
            
    gh.factory<_serviceDetailCubit.ServiceDetailCubit>(
        () => _serviceDetailCubit.ServiceDetailCubit(gh<_serviceRepo.ServiceRepository>()));

    gh.lazySingleton<_cartLocalDs.CartLocalDataSource>(
        () => _cartLocalDs.CartLocalDataSourceImpl());
        
    gh.lazySingleton<_cartRepo.CartRepository>(
        () => _cartRepoImpl.CartRepositoryImpl(localDataSource: gh<_cartLocalDs.CartLocalDataSource>()));
        
    gh.factory<_cartCubit.CartCubit>(
        () => _cartCubit.CartCubit(gh<_cartRepo.CartRepository>()));

    gh.lazySingleton<_bookingRepo.BookingRepository>(
        () => _bookingRepoImpl.BookingRepositoryImpl(networkInfo: gh<_networkInfo.NetworkInfo>()));
        
    gh.factory<_bookingCubit.BookingCubit>(
        () => _bookingCubit.BookingCubit(gh<_bookingRepo.BookingRepository>()));

    return this;
  }
}

class _$RegisterModule extends _iX.RegisterModule {}
