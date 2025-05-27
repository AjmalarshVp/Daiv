import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/temple/domain/temple_repo.dart';
import 'package:daiv/module/temple/model/arti_model.dart';
import 'package:daiv/module/temple/model/arti_search_model.dart';
import 'package:daiv/module/temple/model/get_all_deity_model.dart';
import 'package:daiv/module/temple/model/get_configured_temple.dart';
import 'package:daiv/module/temple/model/search_model.dart';
import 'package:daiv/module/temple/model/temple_config_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:dio/dio.dart';

import '../../language/domain/use_case.dart';

class TempleRepoImpl extends TempleRepo {
  final NetworkService _service = NetworkService();

  @override
  Future<DeityModel> getAllDeities(bool isAll) async {
    NetworkResponseModel responseModel = await _service.get(
      endpoint: ApiEndPoints.getAllDeity,
      queryParameters: {
        'languageCode': await LanguageUseCase().checkIfThereAnyLocale(),
        "size": 1000,
        "page": 0,
        "isDefaultDieties": isAll
      },
    );
    if (responseModel.error) {
      throw responseModel;
    }
    DeityModel deity = DeityModel.fromJson(responseModel.body);
    return deity;
  }

  @override
  Future<bool> postTempleConfig(List<int> selectedIndex) async {
    NetworkResponseModel responseModel = await _service.put(
        endpoint: ApiEndPoints.dietyReplace,
        data: {"parentIds": selectedIndex});
    if (responseModel.code == 200) {
      return true;
    }
    return false;
  }

  @override
  Future<GetConfiguredTempleModel> getConfiguredTemple() async {
    NetworkResponseModel responseModel = await _service.get(
      endpoint: ApiEndPoints.getTempleConfig,
    );
    if (responseModel.error) {
      throw responseModel;
    }
    GetConfiguredTempleModel data =
        GetConfiguredTempleModel.fromJson(responseModel.body);
    return data;
  }

  @override
  Future<SearchModel> search(String query) async {
    NetworkResponseModel responseModel = await _service.get(
        endpoint: ApiEndPoints.searchDeity, queryParameters: {'title': query});

    if (responseModel.error) {
      throw responseModel;
    }

    SearchModel data = SearchModel.fromJson(responseModel.body);
    return data;
  }

  @override
  Future<ArtiModel> getAllArti() async {
    NetworkResponseModel responseModel =
        await _service.get(endpoint: ApiEndPoints.getArti);
    if (responseModel.error) {
      throw responseModel;
    }

    ArtiModel model = ArtiModel.fromJson(responseModel.body);
    return model;
  }

  @override
  Future<ArtiSearchModel> searchArti(String query) async {
    NetworkResponseModel responseModel = await _service.get(
      endpoint: ApiEndPoints.searchArtiSong,
      queryParameters: {
        'title': query,
      },
    );
    if (responseModel.error) {
      throw responseModel;
    }
    ArtiSearchModel model = ArtiSearchModel.fromJson(responseModel.body);
    return model;
  }

  @override
  Future<bool> postNewDeity(FormData query) async {
    NetworkResponseModel responseModel = await _service.post(
      endpoint: ApiEndPoints.postNewDeity,
      formData: query,
    );
    if (responseModel.code == 200) {
      return true;
    }
    return false;
  }

  @override
  Future<bool> userPerformPuja() async {
    NetworkResponseModel responseModel = await _service.put(
      endpoint: ApiEndPoints.userPerformPuja,
    );
    if (responseModel.code == 200) {
      return true;
    }
    return false;
  }
}
