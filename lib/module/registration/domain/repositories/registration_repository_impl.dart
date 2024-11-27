import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/registration/domain/repositories/registration_repository.dart';
import 'package:daiv/module/registration/model/onboard_req_model.dart';
import 'package:daiv/module/registration/model/onboard_res_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class RegistrationApiImpl extends OnboardApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<OnboardResModel> createAccount(OnboardReqModel params) async {
    NetworkResponseModel response = await networkService.post(
        endpoint: ApiEndPoints.registerUser, data: params.toJson());

    if (response.error) {
      throw response;
    }

    return OnboardResModel.fromJson(response.body);
  }
}
