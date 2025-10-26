import 'package:commerce/feature/products/domain/entity/product_entity.dart';

abstract class ProductState{}
class ProductIntional extends ProductState{}
class ProductLoading extends ProductState{}
class ProductSucsses extends ProductState{
  final List<ProductEntity> products;
  ProductSucsses(this.products);
}
class ProductError extends ProductState{
  final String message;
  ProductError(this.message);
}
class ProductCounterQuntity extends ProductState{}