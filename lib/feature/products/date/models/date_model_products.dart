
import 'package:commerce/feature/products/date/models/category_products.dart';
import 'package:commerce/feature/products/domain/entity/product_entity.dart';
class DataModelProducts {
  int? sold;
  List<String>? images;
  int? ratingsQuantity;
  String? sId;
  String? title;
  String? slug;
  String? description;
  int? quantity;
  int? price;
  String? imageCover;
  CategoryProducts? category;
  CategoryProducts? brand;
  double? ratingsAverage;
  String? createdAt;
  String? updatedAt;
  String? id;
  int? priceAfterDiscount;

  DataModelProducts({this.sold,
    this.images,
    this.ratingsQuantity,
    this.sId,
    this.title,
    this.slug,
    this.description,
    this.quantity,
    this.price,
    this.imageCover,
    this.category,
    this.brand,
    this.ratingsAverage,
    this.createdAt,
    this.updatedAt,
    this.id,
    this.priceAfterDiscount,
    });

  DataModelProducts.fromJson(Map<String, dynamic> json) {
    sold = json['sold'];
    images = (json['images']as List<dynamic>).cast<String>();
    ratingsQuantity = json['ratingsQuantity'];
    sId = json['_id'];
    title = json['title'];
    slug = json['slug'];
    description = json['description'];
    quantity = json['quantity'];
    price = json['price'];
    imageCover = json['imageCover'];
    category = json['category'] != null
        ? new CategoryProducts.fromJson(json['category'])
        : null;
    brand = json['brand'] != null ? new CategoryProducts.fromJson(json['brand']) : null;
    ratingsAverage = json['ratingsAverage'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    id = json['id'];
    priceAfterDiscount = json['priceAfterDiscount'];
   }
   ProductEntity toEntity ()=>ProductEntity(
     images:images,
     ratingsQuantity:ratingsQuantity,
     title:title,
     slug:slug,
     description:description,
     quantity:quantity,
     price:price,
     imageCover:imageCover,
     ratingsAverage:ratingsAverage,
     id:id,
     priceAfterDiscount:priceAfterDiscount,
   );
}