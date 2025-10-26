import 'package:commerce/core/error/failure.dart';
import 'package:commerce/feature/products/domain/entity/product_entity.dart';
import 'package:dartz/dartz.dart';

abstract class ProductsRepository{
Future<Either<Failure,List<ProductEntity>>>getProduct(String? categoryId);
}