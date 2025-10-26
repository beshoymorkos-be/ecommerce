import 'package:commerce/feature/products/domain/use_cases/get_products.dart';
import 'package:commerce/feature/products/presentation/cubit/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class  ProductCubit extends Cubit<ProductState>{
  final GetProducts _getProducts;
  ProductCubit(this._getProducts):super(ProductIntional());
  Future<void>getProducts(String categoryId)async{
    emit(ProductLoading());
    final results=await _getProducts(categoryId);
    results.fold((filure)=>emit(ProductError(filure.message)),

        (products)=>emit(ProductSucsses(products)));
  }
   void getCounter(){
    emit(ProductCounterQuntity());
  }
}