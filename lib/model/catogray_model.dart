import 'dart:convert';

CatogriesModel catogriesModelFromJson(String str) =>
    CatogriesModel.fromJson(json.decode(str));

class CatogriesModel {
  List<Category> categories;

  CatogriesModel({
    required this.categories,
  });

  factory CatogriesModel.fromJson(Map<String, dynamic> json) => CatogriesModel(
        categories: List<Category>.from(
            json["categories"].map((x) => Category.fromJson(x))),
      );
}

class Category {
  String name;
  List<String> subcategoris;

  Category({
    required this.name,
    required this.subcategoris,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        name: json["name"],
        subcategoris: List<String>.from(json["subcategoris"].map((x) => x)),
      );
}
