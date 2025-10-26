import 'package:commerce/feature/home/data/models/get_categories.dart';

abstract class HomeRemoteDataSource{
  Future<CategoriesResoponse>getCategory();
}