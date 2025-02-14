import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/prints.dart';
import 'package:dio/dio.dart';

class NetworkCallInterceptors extends Interceptor {
  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    // String? token =
    //     await SecureStorage().read(key: SecureStorageEnum.token.name);
    String token =
        "eyJhbGciOiJIUzI1NiJ9.eyJwaG9uZU51bWJlciI6Ijg4NjcyNzU5ODkiLCJjb3VudHJ5Q29kZSI6Iis5MSIsImZ1bGxOYW1lIjoiTmlzY2hpdGhhIEciLCJSb2xlcyI6WyJST0xFX1VTRVIiXSwic2lnblVwU3RhZ2UiOiJFTUFJTF9OT1RfVkVSSUZJRUQiLCJ1c2VySWQiOjI0MywiZW1haWwiOiJlb2Vvc0BnbWFpbC5jb20iLCJzdWIiOiJhYTA2MDc1Ni0wMTMyLTRmYjUtOTUzNC00YTQ3MGIxYTQ4MzciLCJpYXQiOjE3Mzk1MTM4NzEsImV4cCI6MTczOTYwMDI3MX0.uwlTTYqSofPmRNO-ongKHcnOrSwp5UPiNBJ2ih19oqk";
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
