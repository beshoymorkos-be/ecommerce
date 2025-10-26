import 'package:commerce/core/api_constants.dart';
import 'package:commerce/core/error/app_exception.dart';
import 'package:commerce/feature/auth/data/data_source/remote/remote_data_source.dart';
import 'package:commerce/feature/auth/data/models/login_request.dart';
import 'package:commerce/feature/auth/data/models/login_response.dart';
import 'package:commerce/feature/auth/data/models/signup_request.dart';
import 'package:commerce/feature/auth/data/models/signup_response.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
@Singleton(as: RemoteDataSource)
class RemoteApiDataSource extends RemoteDataSource{
  final Dio dio;
  RemoteApiDataSource(this.dio);
  @override
  Future<LoginResponse> Login(LoginRequest request) async {
    try {
      final response = await dio.post(
          ApiConstants.logInEndpont,
          data: request.toJson()
      );
      print("➡️ Data: ${request.toJson()}");

      print(response.data);
      return LoginResponse.fromJson(response.data);
    }catch(excption){
       String? message;
      if(excption is DioException){
        message=excption.response?.data['message'];
      }
      throw RemoteException(message??'Failed to Register');
    }
  }
  @override
  Future<SignupResponse> Regsiter(SignupRequest request) async {
    try {
      final response = await dio.post(
          ApiConstants.registerEndpont,
          data: request.toJson()
      );
      print("➡️ Data: ${request.toJson()}");

      print(response.data);
      return SignupResponse.fromJson(response.data);
    }catch(excption){
      String?message;
      if(excption is DioException){
        message=excption.response?.data['message'];
      }
      throw RemoteException(message??'Failed to Login');
    }
  }
}