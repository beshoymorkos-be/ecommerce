// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:commerce/core/di/register_module.dart' as _i32;
import 'package:commerce/feature/auth/data/data_source/local/local_data_source.dart'
    as _i673;
import 'package:commerce/feature/auth/data/data_source/local/local_shared.dart'
    as _i491;
import 'package:commerce/feature/auth/data/data_source/remote/remote_api_data_source.dart'
    as _i944;
import 'package:commerce/feature/auth/data/data_source/remote/remote_data_source.dart'
    as _i124;
import 'package:commerce/feature/auth/data/repositoris/auth_repository.dart'
    as _i833;
import 'package:commerce/feature/auth/domain/repositoris/auth_repositoris.dart'
    as _i559;
import 'package:commerce/feature/auth/domain/use_cases/login.dart' as _i1001;
import 'package:commerce/feature/auth/domain/use_cases/register.dart' as _i621;
import 'package:commerce/feature/auth/presentation/cubit/auth_cubit.dart'
    as _i692;
import 'package:commerce/feature/home/data/data_source/remote/home_remote_data_source.dart'
    as _i794;
import 'package:commerce/feature/home/data/data_source/remote/remote_api_data_source.dart'
    as _i190;
import 'package:commerce/feature/home/data/repositoris/home_repository_impl.dart'
    as _i1018;
import 'package:commerce/feature/home/domain/repositoris/home_repositroy.dart'
    as _i343;
import 'package:commerce/feature/home/domain/use_cases/get_category.dart'
    as _i786;
import 'package:commerce/feature/home/presentation/cubit/home_cubit.dart'
    as _i189;
import 'package:commerce/feature/products/date/date_source/remote_data_source/product_remote_api_data_source.dart'
    as _i333;
import 'package:commerce/feature/products/date/date_source/remote_data_source/product_remote_data_source.dart'
    as _i585;
import 'package:commerce/feature/products/date/repository/product_repository_impl.dart'
    as _i133;
import 'package:commerce/feature/products/domain/repositoris/products_repository.dart'
    as _i166;
import 'package:commerce/feature/products/domain/use_cases/get_products.dart'
    as _i661;
import 'package:commerce/feature/products/presentation/cubit/product_cubit.dart'
    as _i521;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.getPrefs(),
      preResolve: true,
    );
    gh.singleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i585.ProductRemoteDataSource>(
        () => _i333.ProductRemoteApiDataSource(gh<_i361.Dio>()));
    gh.lazySingleton<_i166.ProductsRepository>(
        () => _i133.ProductRepositoryImpl(gh<_i585.ProductRemoteDataSource>()));
    gh.lazySingleton<_i794.HomeRemoteDataSource>(
        () => _i190.RemotAPIDataSource(gh<_i361.Dio>()));
    gh.singleton<_i124.RemoteDataSource>(
        () => _i944.RemoteApiDataSource(gh<_i361.Dio>()));
    gh.lazySingleton<_i661.GetProducts>(
        () => _i661.GetProducts(gh<_i166.ProductsRepository>()));
    gh.singleton<_i673.LocalDataSource>(
        () => _i491.LocalShared(gh<_i460.SharedPreferences>()));
    gh.singleton<_i559.AuthRepositoris>(() => _i833.AuthRepository(
          gh<_i124.RemoteDataSource>(),
          gh<_i673.LocalDataSource>(),
        ));
    gh.lazySingleton<_i343.HomeRepositroy>(
        () => _i1018.HomeRepositoryImpl(gh<_i794.HomeRemoteDataSource>()));
    gh.lazySingleton<_i786.GetCategory>(
        () => _i786.GetCategory(gh<_i343.HomeRepositroy>()));
    gh.factory<_i521.ProductCubit>(
        () => _i521.ProductCubit(gh<_i661.GetProducts>()));
    gh.singleton<_i1001.Login>(() => _i1001.Login(gh<_i559.AuthRepositoris>()));
    gh.singleton<_i621.Register>(
        () => _i621.Register(gh<_i559.AuthRepositoris>()));
    gh.singleton<_i692.AuthCubit>(() => _i692.AuthCubit(
          gh<_i1001.Login>(),
          gh<_i621.Register>(),
        ));
    gh.lazySingleton<_i189.HomeCubit>(
        () => _i189.HomeCubit(gh<_i786.GetCategory>()));
    return this;
  }
}

class _$RegisterModule extends _i32.RegisterModule {}
