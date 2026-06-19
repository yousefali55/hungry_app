import 'package:bloc/bloc.dart';
import 'package:hungry_app/features/products/data/category_repository.dart';
import 'package:hungry_app/features/products/models/categories_model.dart';
import 'package:meta/meta.dart';

part 'get_categories_state.dart';

class GetCategoriesCubit extends Cubit<GetCategoriesState> {
  GetCategoriesCubit() : super(GetCategoriesInitial());
  final CategoryRepository _repository = CategoryRepository();
  Future<void> getCategories() async{
    emit(GetCategoriesLoading());
    try{
      final categories = await _repository.getCategories();
      print(categories);
      emit(GetCategoriesSuccess(categories: categories));
    }
    catch(e){
      print(33333333333);
      print(e.toString());
      emit(GetCategoriesFailure(error: e.toString()));
    }
  }
}
