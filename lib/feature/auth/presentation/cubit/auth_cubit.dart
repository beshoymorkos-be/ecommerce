import 'package:commerce/core/error/failure.dart';
import 'package:commerce/feature/auth/data/data_source/local/local_shared.dart';
import 'package:commerce/feature/auth/data/data_source/remote/remote_api_data_source.dart';
import 'package:commerce/feature/auth/data/models/login_request.dart';
import 'package:commerce/feature/auth/data/models/signup_request.dart';
import 'package:commerce/feature/auth/data/repositoris/auth_repository.dart';
import 'package:commerce/feature/auth/domain/use_cases/login.dart';
import 'package:commerce/feature/auth/domain/use_cases/register.dart';
import 'package:commerce/feature/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthCubit extends Cubit<AuthState>{
  AuthCubit(this._login,this._register):super(AuthInitial());
final Login _login;
final Register _register;
  Future<void>register(SignupRequest request)async{
    emit(RegisterLoading());
     final results= await _register(request);
      print('scusses');
results.fold((Failure)=>emit(RegisterError(Failure.message)),
    (_)=>emit(RegisterScusses()));


  }
  Future<void>login(LoginRequest request)async{
    emit(LoginLoading());
     final results= await _login(request);
      print('scusses');
  results.fold((Failure)=>emit(LoginError(Failure.message)),
      (_)=>emit(LoginScusses()));




  }

}