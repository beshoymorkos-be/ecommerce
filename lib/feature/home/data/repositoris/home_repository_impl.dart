import 'package:commerce/core/error/app_exception.dart';
import 'package:commerce/core/error/failure.dart';
import 'package:commerce/feature/home/data/data_source/remote/home_remote_data_source.dart';
import 'package:commerce/feature/home/domain/entites/category_entity.dart';
import 'package:commerce/feature/home/domain/repositoris/home_repositroy.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
@LazySingleton(as:HomeRepositroy)
class HomeRepositoryImpl implements HomeRepositroy{
   HomeRemoteDataSource _homeRemoteDataSourcem;
  HomeRepositoryImpl(this._homeRemoteDataSourcem);
  @override
  Future<Either<Failure,List<CategoryEntity>>> getCategory()async {
    try{
      final response=await _homeRemoteDataSourcem.getCategory();
      return Right(response.data!.map((categoryModel)=>
          categoryModel.toEntity()).toList());
    } on RemoteException catch(e){
      return Left(Failure(e.message));
    }
  }

}