import 'package:daiv/module/authentication/model/sign_in_req_model.dart';
import 'package:daiv/module/authentication/model/sign_in_res_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_new_user_req_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_new_user_res_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_old_user_req_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_old_user_res_model.dart';

abstract class AuthApi {
  /// Get sign in otp
  Future<SignInResModel> signIn(SignInReqModel params);

  /// Verify sign in otp
  Future<VerifyOtpNewUserResModel> verifyOtpNewUser(
      VerifyOtpNewUserReqModel params);

  /// Verify sign in otp
  Future<VerifyOtpOldUserResModel> verifyOtpOldUser(
      VerifyOtpOldUserReqModel params);
}
