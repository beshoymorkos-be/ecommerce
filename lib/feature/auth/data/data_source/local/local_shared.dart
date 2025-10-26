import 'package:commerce/core/api_constants.dart';
import 'package:commerce/core/error/app_exception.dart';
import 'package:commerce/feature/auth/data/data_source/local/local_data_source.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
@Singleton(as:LocalDataSource )
class LocalShared extends LocalDataSource{
  final SharedPreferences sharedPreferences;
  LocalShared(this.sharedPreferences);
  @override
  Future<String?> getToken()async {
    try {
      return sharedPreferences.getString(KeyConstants.keytoken);
    }catch(_){
      throw LocalException('Failed to save token');
    }
  }
  @override
  Future<void> saveToken(String token)async {
    try {
      await sharedPreferences.setString(KeyConstants.keytoken, token);
    }catch(_){
      throw LocalException('Failed to get token');
    }
  }
}