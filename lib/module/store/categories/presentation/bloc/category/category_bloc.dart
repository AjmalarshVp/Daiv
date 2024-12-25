import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/store/categories/data/model/categories_model.dart';
import 'package:daiv/module/store/categories/domain/repositories/category_api.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryApi categoryApi;

  CategoryBloc({required this.categoryApi}) : super(InitialState()) {
    on<GetCategories>(_getCategories);
  }

  void _getCategories(GetCategories event, Emitter<CategoryState> emit) async {
    try {
      CategoriesModel response = await categoryApi.getCategories();
      emit(Categories(data: response));
    } on NetworkResponseModel catch (e) {
      emit(Error(errorMessage: e.message));
    }
  }
}
