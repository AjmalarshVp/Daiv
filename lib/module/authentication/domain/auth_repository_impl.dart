import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/authentication/model/sign_in_req_model.dart';
import 'package:daiv/module/authentication/model/sign_in_res_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_new_user_req_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_new_user_res_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_old_user_req_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_old_user_res_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import 'auth_repository.dart';

class AuthApiImpl extends AuthApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<SignInResModel> signIn(SignInReqModel params) async {
    NetworkResponseModel response = await networkService.post(
        endpoint: ApiEndPoints.logIn, data: params.toJson());
    if (response.error) {
      throw response;
    }
    print('|-------------------------------------------------------|');
    print(
        '|-------------           ${response.body}           ------------------|');
    print('|-------------------------------------------------------|');
    return SignInResModel.fromJson(response.body);
  }

  @override
  Future<VerifyOtpOldUserResModel> verifyOtpOldUser(
      VerifyOtpOldUserReqModel params) async {
    NetworkResponseModel response = await networkService.post(
        endpoint: ApiEndPoints.otpLogin, data: params.toJson());
    if (response.error) {
      throw response;
    }

    return VerifyOtpOldUserResModel.fromJson(response.body);
  }

  @override
  Future<VerifyOtpNewUserResModel> verifyOtpNewUser(
      VerifyOtpNewUserReqModel params) async {
    NetworkResponseModel response = await networkService.post(
        endpoint: ApiEndPoints.verifyOtp, data: params.toJson());

    if (response.error) {
      throw response;
    }

    return VerifyOtpNewUserResModel.fromJson({});
  }
}
