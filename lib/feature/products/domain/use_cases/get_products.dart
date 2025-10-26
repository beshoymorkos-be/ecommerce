import 'package:commerce/feature/products/domain/repositoris/products_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../entity/product_entity.dart';
@lazySingleton
class GetProducts{
  final ProductsRepository _repository;
  GetProducts(this._repository);
  Future<Either<Failure, List<ProductEntity>>> call(categoryId) =>
      _repository.getProduct(categoryId);
}