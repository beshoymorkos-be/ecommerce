import 'package:commerce/feature/auth/data/models/user.dart';

class SignupResponse{
  String? message;
  User? user;
  String? token;

  SignupResponse({this.message, this.user, this.token});

  SignupResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    token = json['token'];
  }
}