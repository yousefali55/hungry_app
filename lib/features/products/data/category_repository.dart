import 'package:dio/dio.dart';
import 'package:hungry_app/core/network/dio_client.dart';
import 'package:hungry_app/features/products/models/categories_model.dart';

class CategoryRepository {
  final Dio dio = DioClient().dio;
  Future<List<CategoryModel>> getCategories() async {
    final response = await dio.get('/categories');
    print(response);
    return CategoriesModel.fromJson(response.data).data;
  }
}
