import 'package:commerce/core/error/failure.dart';
import 'package:commerce/feature/auth/data/models/login_request.dart';
import 'package:commerce/feature/auth/data/models/signup_request.dart';
import 'package:commerce/feature/auth/data/models/user.dart';
import 'package:commerce/feature/auth/domain/entites/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepositoris{
  Future<Either<Failure,UserEntity?>>register(SignupRequest request);
  Future<Either<Failure,UserEntity?>>login(LoginRequest request);
}
