import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api_constants.dart';

@module
abstract class RegisterModule {
  @singleton
  Dio get dio => Dio(BaseOptions(baseUrl: ApiConstants.baseURL
      ,receiveDataWhenStatusError: true
  ));
  @preResolve
  Future<SharedPreferences> getPrefs() => SharedPreferences.getInstance();

}