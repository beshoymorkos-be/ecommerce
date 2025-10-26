import 'package:commerce/feature/home/data/models/category_model.dart';

import 'meta_data.dart';

class CategoriesResoponse {
  int? results;
  Metadata? metadata;
  List<CategoryModel>? data;

  CategoriesResoponse({this.results, this.metadata, this.data});

  CategoriesResoponse.fromJson(Map<String, dynamic> json) {
    results = json['results'];
    metadata = json['metadata'] != null
        ? new Metadata.fromJson(json['metadata'])
        : null;
    if (json['data'] != null) {
      data = <CategoryModel>[];
      json['data'].forEach((v) {
        data!.add(new CategoryModel.fromJson(v));
      });
    }
  }

}
