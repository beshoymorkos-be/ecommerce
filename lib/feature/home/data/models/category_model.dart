

import 'package:commerce/feature/home/domain/entites/category_entity.dart';

class CategoryModel {
  String? sId;
  String? name;
  String? slug;
  String? image;
  String? createdAt;
  String? updatedAt;

  CategoryModel(
      {this.sId,
        this.name,
        this.slug,
        this.image,
        this.createdAt,
        this.updatedAt});

  CategoryModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    slug = json['slug'];
    image = json['image'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

CategoryEntity toEntity()=>CategoryEntity(
  name: name,
  image: image,
  sId: sId
);
}

