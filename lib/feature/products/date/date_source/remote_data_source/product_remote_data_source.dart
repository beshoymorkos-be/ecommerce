import 'package:commerce/feature/products/date/models/product_response.dart';

abstract class ProductRemoteDataSource{
Future<ProductResponse>getProducts(String? categoryId);
}