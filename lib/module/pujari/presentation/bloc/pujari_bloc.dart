import 'package:daiv/module/pujari/data/model/category_detail_model.dart';
import 'package:daiv/module/pujari/data/model/category_model.dart';
import 'package:daiv/module/pujari/data/model/filter_json_model.dart';
import 'package:daiv/module/pujari/data/model/filtered_pujari_model.dart';
import 'package:daiv/module/pujari/data/model/option_model.dart';
import 'package:daiv/module/pujari/data/model/sub_category_model.dart';
import 'package:daiv/module/pujari/domain/pujari_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'pujari_event.dart';

part 'pujari_state.dart';

class PujariBloc extends Bloc<PujariEvent, PujariState> {
  late PujariRepo repository;

  PujariBloc(this.repository) : super(PujariInitial()) {
    on<GetAllPujariCategory>(_getAllPujariCategory);
    on<GetPujariSubCategory>(_getPujariSubCategory);
    on<GetSubCategoryDetail>(_getSubCategoryDetail);
    on<GetAllOptions>(_getAllOptions);
    on<GetFilteredPujari>(_getFilteredPujari);
  }

  _getAllPujariCategory(
      GetAllPujariCategory event, Emitter<PujariState> emit) async {
    List<Response> data = await repository.getAllPujariCategory();
    emit(PujariCategoryState(data: data));
  }

  _getPujariSubCategory(
      GetPujariSubCategory event, Emitter<PujariState> emit) async {
    List<SubCategoryResponse> data =
        await repository.getPujariSubCategory(event.id);
    emit(PujariSubCategoryState(data: data));
  }

  _getSubCategoryDetail(
      GetSubCategoryDetail event, Emitter<PujariState> emit) async {
    CategoryDetailModel data = await repository.getCategoryDetail(event.id);
    emit(SubCategoryDetailState(data: data));
  }

  _getAllOptions(GetAllOptions event, Emitter<PujariState> emit) async {
    OptionsModel data = await repository.getAllOption();
    emit(OptionsState(data: data));
  }

  _getFilteredPujari(GetFilteredPujari event, Emitter<PujariState> emit) async {
    FilterJsonModel model = FilterJsonModel();
    model.addField('caste', event.caste);
    model.addField('state', event.state);
    model.addField('pujaMode', event.mode);
    // model.addField('subCategoryId', event.subCategoryId);
    model.addField('size', 100);

    List<PujariContent> data = await repository.getFilteredPujari(model);
    emit(FilteredPujariState(data: data));
  }
}
