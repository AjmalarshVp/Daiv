import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/prints.dart';
import 'package:dio/dio.dart';

class NetworkCallInterceptors extends Interceptor {
  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    String? token =
        await SecureStorage().read(key: SecureStorageEnum.token.name);
    if ((options.path != ApiEndPoints.logIn) ||
        (options.path != ApiEndPoints.verifyOtp) ||
        (options.path != ApiEndPoints.otpLogin) ||
        (options.path != ApiEndPoints.registerUser)) {
      options.headers.addAll({"Authorization": "Bearer $token"});
      // if (AuthService.isLoggedIn) {
      //   options.headers.addAll({"Authorization": "Bearer $token"});
      // }
    }

    printRequest(
        "<================ Network Call Request ================> \nPath ====> ${options.uri}\nData ====> ${options.data?.toString()} \nQuery ====> ${options.queryParameters} \nToken ====> $token");
    super.onRequest(options, handler);
  }

  @override
  Future<void> onResponse(
      Response response, ResponseInterceptorHandler handler) async {
    printResponse(
        "<================ Network Call Response ================> \nResponse status code ====> ${response.statusCode} \nResponse data ====> ${response.data}");
    super.onResponse(response, handler);
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    printError(
        "<================ Network Call Error ================> \nError response ====> ${err.response?.data.toString()}\n Error status code ====> ${err.response?.statusCode.toString()}");

    super.onError(err, handler);
  }
}
