class CategoriesModel {
  final int code;
  final String message;
  final List<CategoryModel> data;

  CategoriesModel({
    required this.code,
    required this.message,
    required this.data,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) {
    return CategoriesModel(
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
      data:
          (json['data'] as List).map((a) => CategoryModel.fromJson(a)).toList(),
    );
  }
}

class CategoryModel {
  final int id;
  final String name;

  CategoryModel({
    required this.id,
    required this.name,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] ?? '',
    );
  }
}
