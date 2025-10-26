
import 'package:commerce/feature/home/domain/use_cases/get_category.dart';
import 'package:commerce/feature/home/presentation/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@lazySingleton
class HomeCubit extends Cubit<HomeState>{
  HomeCubit(this._getCategory):super(HomeIntioal()
  ){
   getCategoris();
  }
  final GetCategory _getCategory;
  Future<void>getCategoris()async{
    emit(HomeLoading());
    final results=await _getCategory();
    results.fold((failure)=>emit(HomeError(failure.message)),
        (categoris)=>emit(HomeSucsses(categoris)));
  }
}