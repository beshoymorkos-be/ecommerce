import 'package:commerce/feature/auth/data/models/login_request.dart';
import 'package:commerce/feature/auth/domain/repositoris/auth_repositoris.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failure.dart';
import '../entites/user_entity.dart';
@singleton
class Login{
  final AuthRepositoris _authRepositoris;
  Login(this._authRepositoris);
  Future<Either<Failure, UserEntity?>> call (LoginRequest request)=>
      _authRepositoris.login(request);
}
