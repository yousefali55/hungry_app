class ProductsModel {
  final int code;
  final String message;
  final List<ProductModel> data;

  ProductsModel(
      {required this.code, required this.message, required this.data});
  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    return ProductsModel(
      code: json['code'],
      message: json['message'],
      data: List<ProductModel>.from(
        json['data'].map(
          (a) => ProductModel.fromJson(a),
        ),
      ),
    );
  }
}
class ProductModel {
  final int id;
  final String name;
  final String description;
  final String image;
  final String rating;
  final String price;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.rating,
    required this.price,
  });
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
      rating: json['rating'],
      price: json['price'],
    );
  }
}