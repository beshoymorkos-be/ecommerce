abstract class AuthState{
}
class AuthInitial extends AuthState{}
class RegisterScusses extends AuthState{}
class RegisterLoading extends AuthState{}
class RegisterError extends AuthState{
  final String massege;
  RegisterError(this.massege);
}
class LoginScusses extends AuthState{}
class LoginLoading extends AuthState{}
class LoginError extends AuthState{
  final String massege;
  LoginError(this.massege);
}
