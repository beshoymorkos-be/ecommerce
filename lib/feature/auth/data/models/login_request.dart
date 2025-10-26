class LoginRequest{
  final String password;
  final String email;
  LoginRequest({
    required this.password,
    required this.email});
  Map<String,dynamic>toJson()=>{
    'password':password,
    'email':email
};
}