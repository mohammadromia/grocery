// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/shop/data/datasources/shop_ds.dart' as _i565;
import '../../features/shop/data/repositories/shop_repo.dart' as _i1071;
import '../../features/shop/presentation/cubit/shop_cubit.dart' as _i14;
import '../../routers/app_router.dart' as _i807;
import '../register_module/register_module.dart' as _i215;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i807.AppRouter>(() => registerModule.appRouter);
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i565.ShopDS>(() => _i565.ShopDSImpl(gh<_i361.Dio>()));
    gh.lazySingleton<_i1071.ShopRepo>(
      () => _i1071.ShopRepoImpl(shopDS: gh<_i565.ShopDS>()),
    );
    gh.factory<_i14.ShopCubit>(() => _i14.ShopCubit(gh<_i1071.ShopRepo>()));
    return this;
  }
}

class _$RegisterModule extends _i215.RegisterModule {}
