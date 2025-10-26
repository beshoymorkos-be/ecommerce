import 'package:commerce/feature/auth/data/models/login_request.dart';
import 'package:commerce/feature/auth/data/models/login_response.dart';
import 'package:commerce/feature/auth/data/models/signup_request.dart';
import 'package:commerce/feature/auth/data/models/signup_response.dart';

abstract class RemoteDataSource{
  Future<LoginResponse>Login(LoginRequest request);
  Future<SignupResponse>Regsiter(SignupRequest request);
}