class CategoryProducts {
  String? sId;
  String? name;
  String? slug;
  String? image;

  CategoryProducts({this.sId, this.name, this.slug, this.image});

  CategoryProducts.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    slug = json['slug'];
    image = json['image'];
  }
}
