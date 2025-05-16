import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/prints.dart';
import 'package:dio/dio.dart';

class NetworkCallInterceptors extends Interceptor {
  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    String? token ="eyJhbGciOiJIUzI1NiJ9.eyJwaG9uZU51bWJlciI6Ijg0OTY5NjMzODAiLCJjb3VudHJ5Q29kZSI6Iis5MSIsImZ1bGxOYW1lIjoiUmFqYXNoZWthciByZWRkeSBUIFIiLCJSb2xlcyI6WyJST0xFX1NFTExFUl9FQ09NTSIsIlJPTEVfUFVST0hJVCIsIlJPTEVfU1lTVEVNX0FETUlOIiwiUk9MRV9VU0VSIiwiUk9MRV9URU1QTEVfQUdFTlQiLCJST0xFX1RFTVBMRV9PV05FUiJdLCJzaWduVXBTdGFnZSI6IkVNQUlMX05PVF9WRVJJRklFRCIsInVzZXJJZCI6MiwiZW1haWwiOiJyYWphc2hla2FyLnJAdmVjdG9yc3RhY2suY28iLCJzdWIiOiJlZDU5MTBiNS1hOTFkLTQ5ZTktOGYxNy02NTUxN2VmYWUwYzgiLCJpYXQiOjE3NDczOTg4NzMsImV4cCI6MTc0NzQ4NTI3M30.tqLfda9zc7XvbQovvxLXqzQzvWoR4jR2JW6eUONnEXI";
        // await SecureStorage().read(key: SecureStorageEnum.token.name);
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
