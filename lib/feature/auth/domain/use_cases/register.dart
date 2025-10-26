import 'package:commerce/feature/auth/data/models/signup_request.dart';
import 'package:commerce/feature/auth/domain/repositoris/auth_repositoris.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failure.dart';
import '../entites/user_entity.dart';
@singleton
class Register{
  final AuthRepositoris _authRepositoris;
  Register(this._authRepositoris);
  Future<Either<Failure, UserEntity?>> call (SignupRequest request)=>
      _authRepositoris.register(request);
}