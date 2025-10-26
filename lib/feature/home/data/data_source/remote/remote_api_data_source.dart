
import 'package:commerce/core/api_constants.dart';
import 'package:commerce/core/error/app_exception.dart';
import 'package:commerce/feature/home/data/models/get_categories.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import 'home_remote_data_source.dart';
@LazySingleton(as: HomeRemoteDataSource)
class RemotAPIDataSource implements HomeRemoteDataSource{
  final Dio _dio;
  RemotAPIDataSource(this._dio);
  @override
  Future<CategoriesResoponse> getCategory() async {
    try {
      final response = await _dio.get(ApiConstants.categoryEndpont);
      return CategoriesResoponse.fromJson(response.data);
    }catch(e){
       String?message;
      if (e is DioException){
        message=e.response?.data['message'];
      }
      throw RemoteException(message??'Failed to Register');
    }
  }
}