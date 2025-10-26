import 'package:commerce/core/error/app_exception.dart';
import 'package:commerce/core/error/failure.dart';
import 'package:commerce/feature/auth/data/data_source/local/local_data_source.dart';
import 'package:commerce/feature/auth/data/data_source/remote/remote_data_source.dart';
import 'package:commerce/feature/auth/data/models/login_request.dart';
import 'package:commerce/feature/auth/data/models/signup_request.dart';
import 'package:commerce/feature/auth/data/models/user.dart';
import 'package:commerce/feature/auth/domain/entites/user_entity.dart';
import 'package:commerce/feature/auth/domain/repositoris/auth_repositoris.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
@Singleton(as: AuthRepositoris)
class AuthRepository implements AuthRepositoris{
  final RemoteDataSource remoteDataSource;
  final LocalDataSource dataSource;
  AuthRepository(this.remoteDataSource,this.dataSource);
  @override
  Future<Either<Failure,UserEntity?>>register(SignupRequest request)async{
    try {
      final response = await remoteDataSource.Regsiter(request);
      await dataSource.saveToken(response.token!);
      return Right(response.user?.toDomain());
    }on AppException catch(excption){
return Left(Failure(excption.message));
    }
  }
  @override
  Future<Either<Failure,UserEntity?>>login(LoginRequest request)async {
    try {
      final response = await remoteDataSource.Login(request);
      await dataSource.saveToken(response.token!);
      return Right(response.user?.toDomain());
    } on AppException catch(excption){
      return Left(Failure(excption.message));
    }
  }
}