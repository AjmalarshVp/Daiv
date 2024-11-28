import 'package:daiv/module/registration/model/onboard_req_model.dart';
import 'package:daiv/module/registration/model/onboard_res_model.dart';

abstract class OnboardApi {
  /// Create account
  Future<OnboardResModel> createAccount(OnboardReqModel params);
}
