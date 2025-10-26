import '../../../home/data/models/meta_data.dart';
import 'date_model_products.dart';

class ProductResponse {
  int? results;
  Metadata? metadata;
  List<DataModelProducts>? data;

  ProductResponse({this.results, this.metadata, this.data});

  ProductResponse.fromJson(Map<String, dynamic> json) {
    results = json['results'];
    metadata = json['metadata'] != null
        ? new Metadata.fromJson(json['metadata'])
        : null;
    if (json['data'] != null) {
      data = <DataModelProducts>[];
      json['data'].forEach((v) {
        data!.add(new DataModelProducts.fromJson(v));
      });
    }
  }
}