import 'package:commerce/feature/home/domain/repositoris/home_repositroy.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failure.dart';
import '../entites/category_entity.dart';
@lazySingleton
class GetCategory{
  final HomeRepositroy _homeRepositroy;
  GetCategory(this._homeRepositroy);
  Future<Either<Failure, List<CategoryEntity>>> call()=>
      _homeRepositroy.getCategory();
}