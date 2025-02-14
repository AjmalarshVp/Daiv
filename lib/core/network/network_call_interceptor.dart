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
    // String token =
    //     "eyJhbGciOiJIUzI1NiJ9.eyJwaG9uZU51bWJlciI6Ijc5OTk1OTExMDUiLCJjb3VudHJ5Q29kZSI6Iis5MSIsImZ1bGxOYW1lIjoiTmlzY2hpdGhhIiwiUm9sZXMiOlsiUk9MRV9TWVNURU1fQURNSU4iLCJST0xFX1RFTVBMRV9BR0VOVCIsIlJPTEVfU0VMTEVSX0VDT01NIiwiUk9MRV9URU1QTEVfT1dORVIiLCJST0xFX1BVUk9ISVQiXSwic2lnblVwU3RhZ2UiOiJPTkJPQVJESU5HX0lOSVRJQVRFRCIsInVzZXJJZCI6MTQ2LCJlbWFpbCI6Im5pc2NoaXRoYS5nQHZlY3RvcnN0YWNrLmNvIiwic3ViIjoibmlzY2hpdGhhLmdAdmVjdG9yc3RhY2suY28iLCJpYXQiOjE3Mzk0MjMwNTQsImV4cCI6MTczOTUwOTQ1NH0.YAVJhzgsqFwsEglb47Yvli4XdEvDa0hDUbaQvLLhcZo";
    if ((options.path != ApiEndPoints.logIn) ||
        (options.path != ApiEndPoints.verifyOtp) ||
        (options.path != ApiEndPoints.otpLogin) ||
        (options.path != ApiEndPoints.registerUser)) {
      options.headers.addAll({"Authorization": "Bearer $token"});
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
