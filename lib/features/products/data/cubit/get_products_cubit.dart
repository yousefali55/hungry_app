import 'package:bloc/bloc.dart';
import 'package:hungry_app/features/products/data/products_repository.dart';
import 'package:hungry_app/features/products/models/products_model.dart';
import 'package:meta/meta.dart';

part 'get_products_state.dart';

class GetProductsCubit extends Cubit<GetProductsState> {
  GetProductsCubit() : super(GetProductsInitial());
  final ProductsRepository _repository = ProductsRepository();
  int? selectedCategoryId;

  Future<void> getProducts({
    int? categoryId,
  }) async {
    selectedCategoryId = categoryId;
    emit(GetProductsLoading());
    try {
      final products = await _repository.getProducts(
        categoryId: categoryId,
      );
      emit(GetProductsSuccess(products: products));
    } catch (e) {
      emit(GetProductsError(message: e.toString()));
    }
  }

  // Future<void> getProductsByCategory(int categoryId) async {
  //   emit(GetProductsLoading());
  //   try {
  //     final products = await ProductsRepository().getProductsByCategory(categoryId);
  //     print('Products by category: $products');
  //     emit(GetProductsSuccess(products: products));
  //   } catch (e) {
  //     emit(GetProductsError(message: e.toString()));
  //   }
  // }
}
