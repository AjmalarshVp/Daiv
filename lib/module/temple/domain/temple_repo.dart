import 'package:daiv/module/temple/model/arti_model.dart';
import 'package:daiv/module/temple/model/arti_search_model.dart';
import 'package:daiv/module/temple/model/get_all_deity_model.dart';
import 'package:daiv/module/temple/model/get_configured_temple.dart';
import 'package:daiv/module/temple/model/search_model.dart';
import 'package:daiv/module/temple/model/temple_config_model.dart';
import 'package:dio/dio.dart';

abstract class TempleRepo {
  Future<DeityModel> getAllDeities(bool isAll);
  Future<GetConfiguredTempleModel> getConfiguredTemple();

  Future<bool> postTempleConfig(List<int> selectedList);
  Future<SearchModel> search(String query);
  Future<ArtiModel> getAllArti();
  Future<ArtiSearchModel> searchArti(String query);
  Future<bool> postNewDeity(FormData query);
  Future<bool> userPerformPuja();
}
