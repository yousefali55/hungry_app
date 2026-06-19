import 'package:dio/dio.dart';
import 'package:hungry_app/core/network/dio_client.dart';
import 'package:hungry_app/features/products/models/products_model.dart';

class ProductsRepository {
  final Dio dio = DioClient().dio;

  Future<List<ProductModel>> getProducts({
    int? categoryId,
  }) async {
    final response = await dio.get(
      '/products',
      queryParameters: {
        if (categoryId != null) 'category_id': categoryId,
      },
    );

    return ProductsModel.fromJson(response.data).data;
  }
}

  // Future<List<ProductModel>> getProductsByCategory(int categoryId) async{
  //   final response = await dio.get('/products?category_id=$categoryId');
  //   return ProductsModel.fromJson(response.data).data;
  // }
