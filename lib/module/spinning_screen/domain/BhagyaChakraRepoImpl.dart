import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/spinning_screen/data/model/bhagyachakra_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import 'BhagyaChakraRepo.dart';

class BhagyaChakraRepoImpl extends BhagyaChakraRepo {
  final NetworkService _service = NetworkService();
  @override
  Future<List<BhagyaChakraResponse>> getYourBhagya() async {
    try {
      NetworkResponseModel model = await _service.get(
        endpoint: ApiEndPoints.getTryBhagya,
      );

      if (model.error) {
        throw model;
      }
      print('|-------------------------------------------------------|');
      print('|-------------            1           ------------------|');
      print('|-------------------------------------------------------|');
      BhagyaChakraModel data = BhagyaChakraModel.fromJson(model.body);
      print('|-------------------------------------------------------|');
      print('|-------------            2           ------------------|');
      print('|-------------------------------------------------------|');
      return data.bhagyaChakraResponses;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<bool> postYourBhagya(int id) async {
    try {
      NetworkResponseModel model = await _service
          .post(endpoint: ApiEndPoints.postBhagya, queryParameters: {
        'selectedBhagyaChakraId': id,
      });

      if (model.error) {
        throw model;
      }
      return true;
    } catch (e) {
      return false;
    }
  }
}
