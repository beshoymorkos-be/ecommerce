import 'package:commerce/feature/home/domain/entites/category_entity.dart';

abstract class HomeState{}
class HomeIntioal extends HomeState{}
class HomeLoading extends HomeState{}
class HomeSucsses extends HomeState{
  final List<CategoryEntity>categoris;
  HomeSucsses(this.categoris);
}
class HomeError extends HomeState{
  final String message;
  HomeError(this.message);
}