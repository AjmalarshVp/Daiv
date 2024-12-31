import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/seva/data/available_temple_item_model.dart';
import 'package:daiv/module/seva/data/seva_model.dart' as seva;
import 'package:daiv/module/seva/data/temple_with_prasadhams_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/domain/i_seva_repository.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

final class SevaRepositoryImpl implements ISevaRepository {
  final _networkService = NetworkService();

  @override
  Future<seva.SevaModel> getItemsByType({required String itemType}) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByItem,
      queryParameters: {
        'itemType': itemType,
      },
    );
    return seva.SevaModel.fromJson(res.body);
  }

  @override
  Future<AvailableTypeTempleModel> getTemplesByItemId({
    required String itemId,
    required String itemType,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getTemplesByItem,
      queryParameters: {
        'itemType': itemType,
        'itemId': itemId,
      },
    );
    return AvailableTypeTempleModel.fromJson(res.body);
  }

  @override
  Future<TempleWithSevasModel> getTempleSevasByTempleId({
    required String templeId,
    required String item,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByTemple,
      queryParameters: {
        'templeId': templeId,
        'itemType': item,
      },
    );
    return TempleWithSevasModel.fromJson(res.body);
  }

  @override
  Future<List<seva.Content>> getTemplePrasadhamsByTempleId({
    required String templeId,
    required String item,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByItem,
      queryParameters: {
        'templeId': templeId,
        'itemType': item,
      },
    );
    List<seva.Content> result = [];
    for(var i in res.body['content']){
      result.add(i);
    }
    return result;
  }
}
