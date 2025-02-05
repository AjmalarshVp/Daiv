import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/spinning_screen/data/model/bhagyachakra_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:daiv/utils/constants/enums.dart';

import 'BhagyaChakraRepo.dart';

class BhagyaChakraRepoImpl extends BhagyaChakraRepo {
  final NetworkService _service = NetworkService();
  @override
  Future<BhagyaChakraModel> getYourBhagya() async {
    final locale = await SecureStorage()
            .read(key: SecureStorageEnum.selectedLocale.name) ??
        'en_US';
    try {
      NetworkResponseModel model = await _service.get(
          endpoint: ApiEndPoints.getTryBhagya,
          queryParameters: {"language": locale});

      if (model.error) {
        throw model;
      }

      BhagyaChakraModel data = BhagyaChakraModel.fromJson(model.body);

      return data;
    } catch (e) {
      throw e.toString();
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
