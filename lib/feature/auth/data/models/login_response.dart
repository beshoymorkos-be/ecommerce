import 'package:commerce/feature/auth/data/models/user.dart';
class LoginResponse{
  String? message;
  User? user;
  String? token;
  LoginResponse({this.message, this.user, this.token});
  LoginResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    token = json['token'];
  }
}