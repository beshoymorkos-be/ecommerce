import 'package:commerce/core/api_constants.dart';
import 'package:commerce/core/error/app_exception.dart';
import 'package:commerce/feature/products/date/date_source/remote_data_source/product_remote_data_source.dart';
import 'package:commerce/feature/products/date/models/product_response.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
@LazySingleton(as:ProductRemoteDataSource )
class ProductRemoteApiDataSource implements ProductRemoteDataSource{
  final Dio _dio;
 const ProductRemoteApiDataSource(this._dio);

  @override
  Future<ProductResponse> getProducts(String? categoryId) async {
    try {
      final response = await _dio.get(ApiConstants.productsEndpont,
          queryParameters: {
            if(categoryId != null)'category': categoryId
          }
      );

      print("📌 Request URL: ${response.realUri}");
      print("API Response: ${response.data}");
      print("Request URL: ${ApiConstants.productsEndpont}?category=$categoryId");
      print("Repository received categoryId: $categoryId");

      return ProductResponse.fromJson(response.data);

    }catch(e){
      String? message;
      if(e is DioException){
        message=e.response?.data['message'];
      }
      print(message);
      throw RemoteException(message??'failed to get products');

    }
  }
}