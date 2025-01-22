import 'dart:math';

import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/store/categories/data/model/sub_categories_model.dart';
import 'package:daiv/module/store/categories/domain/repositories/category_api.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'sub_category_event.dart';
part 'sub_category_state.dart';

class SubCategoryBloc extends Bloc<SubCategoryEvent, SubCategoryState> {
  final CategoryApi categoryApi;

  SubCategoryBloc({required this.categoryApi}) : super(InitialState()) {
    on<GetSubCategories>(_getSubCategories);
  }

  void _getSubCategories(
      GetSubCategories event, Emitter<SubCategoryState> emit) async {
    try {
      SubCategoriesModel response =
          await categoryApi.getSubCategories(event.categoryId);

      emit(SubCategories(data: response));
    } on NetworkResponseModel catch (e) {
      emit(Error(errorMessage: e.message));
    }
  }
}
