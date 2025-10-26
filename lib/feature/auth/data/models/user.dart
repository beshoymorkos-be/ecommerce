import 'package:commerce/feature/auth/domain/entites/user_entity.dart';

class User{
  String? name;
  String? email;
  String? role;

  User({this.name, this.email, this.role});

  User.fromJson(Map<String, dynamic> json) {
  name = json['name'];
  email = json['email'];
  role = json['role'];
  }
UserEntity toDomain()=>UserEntity(
  email: email,
  name: name,
  role: role,
);
  }