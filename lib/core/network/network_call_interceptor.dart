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
      options.headers.addAll({
        //Todo: change to token variable
        "Authorization":
            "Bearer eyJhbGciOiJIUzI1NiJ9.eyJSb2xlcyI6WyJST0xFX1NFTExFUl9FQ09NTSIsIlJPTEVfU1lTVEVNX0FETUlOIiwiUk9MRV9QVVJPSElUIiwiUk9MRV9URU1QTEVfT1dORVIiLCJST0xFX1VTRVIiXSwic2lnblVwU3RhZ2UiOiJFTUFJTF9OT1RfVkVSSUZJRUQiLCJ1c2VySWQiOjE4LCJlbWFpbCI6IkJIQU5VLmRAdmVjdG9yc3RhY2suY28iLCJzdWIiOiJCSEFOVS5kQHZlY3RvcnN0YWNrLmNvIiwiaWF0IjoxNzM0NTg0Nzg1LCJleHAiOjE3MzQ2NzExODV9.1IckktsOtePPYI7qZrzbmYbzUC-W38LlLRepEar9z7M",
      });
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
