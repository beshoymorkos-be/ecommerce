import 'package:commerce/core/error/app_exception.dart';
import 'package:commerce/core/error/failure.dart';
import 'package:commerce/feature/products/date/date_source/remote_data_source/product_remote_data_source.dart';
import 'package:commerce/feature/products/domain/entity/product_entity.dart';
import 'package:commerce/feature/products/domain/repositoris/products_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
@LazySingleton(as:ProductsRepository )
class ProductRepositoryImpl implements ProductsRepository{
  final ProductRemoteDataSource _remoteDataSource;

  ProductRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<ProductEntity>>> getProduct(String? categoryId) async{
    try{
      final response=await _remoteDataSource.getProducts(categoryId);
return Right(response.data!.map((productModel)=>productModel.toEntity()).toList());
    } on RemoteException catch (e){
return Left(Failure(e.message));
    }
  }

}