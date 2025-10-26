import 'package:commerce/core/error/failure.dart';
import 'package:commerce/feature/home/domain/entites/category_entity.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepositroy{
  Future<Either<Failure,List<CategoryEntity>>>getCategory();
}