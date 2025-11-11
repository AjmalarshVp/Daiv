import 'package:daiv/config/environment/environment.dart';
import 'package:dio/dio.dart';

import 'app_config.dart';
import 'network_call_interceptor.dart';
import 'network_response_model.dart';

class NetworkService {
  static final NetworkService _networkService = NetworkService._internal();

  factory NetworkService() {
    return _networkService;
  }

  NetworkService._internal();

  final int localErrorCode = 999;
  final String localErrorType = "not_a_http_call_error";

  ///The HTTP status code for the response can be null if the response was constructed manually.
  /// This error code is used to identify this case.
  final int outOfScopeErrorCode = 998;

  final _dio = Dio(BaseOptions(
    baseUrl: Environment.baseUrl,
    connectTimeout: const Duration(seconds: 60),
    receiveTimeout: const Duration(seconds: 60),
    sendTimeout: const Duration(seconds: 60),
    headers: {
      'Content-Type': 'application/json',
      'accept': 'application/json',
    },
  ))
    ..interceptors.add(NetworkCallInterceptors());

  Future<NetworkResponseModel> get({
    required String endpoint,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return NetworkResponseModel(
        message: response.statusMessage ?? '',
        code: response.statusCode ?? 0,
        body: response.data,
      );
    } on DioException catch (dioException) {
      return NetworkResponseModel(
        error: true,
        errorType: dioException.type.name,
        message: dioException.response?.data.toString() ??
            dioException.message ??
            '',
        code: dioException.response?.statusCode ?? outOfScopeErrorCode,
      );
    } catch (e) {
      return NetworkResponseModel(
        error: true,
        errorType: localErrorType,
        message: e.toString(),
        code: localErrorCode,
      );
    }
  }

  Future<NetworkResponseModel> post({
    required String endpoint,
    Map<String, dynamic>? data,
    FormData? formData,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: formData ?? data,
        queryParameters: queryParameters,
      );
      return NetworkResponseModel(
          message: response.statusMessage!,
          code: response.statusCode!,
          body: response.data);
    } on DioException catch (dioException) {
      return NetworkResponseModel(
          error: true,
          errorType: dioException.type.name,
          message: dioException.response?.data.toString() ??
              dioException.message ??
              '',
          code: dioException.response?.statusCode ?? outOfScopeErrorCode);
    } catch (e) {
      return NetworkResponseModel(
          error: true,
          errorType: localErrorType,
          message: e.toString(),
          code: localErrorCode);
    }
  }

  Future<NetworkResponseModel> put({
    required String endpoint,
    Map<String, dynamic>? data,
    FormData? formData,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: formData ?? data,
        queryParameters: queryParameters,
      );
      return NetworkResponseModel(
          message: response.statusMessage!,
          code: response.statusCode!,
          body: response.data);
    } on DioException catch (dioException) {
      return NetworkResponseModel(
          error: true,
          errorType: dioException.type.name,
          message: dioException.response?.data.toString() ??
              dioException.message ??
              '',
          code: dioException.response?.statusCode ?? outOfScopeErrorCode);
    } catch (e) {
      return NetworkResponseModel(
          error: true,
          errorType: localErrorType,
          message: e.toString(),
          code: localErrorCode);
    }
  }

  Future<NetworkResponseModel> delete({
    required String endpoint,
    Map<String, dynamic>? data,
    FormData? formData,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        data: formData ?? data,
        queryParameters: queryParameters,
      );
      return NetworkResponseModel(
        message: response.statusMessage!,
        code: response.statusCode!,
        body: response.data,
      );
    } on DioException catch (dioException) {
      return NetworkResponseModel(
        error: true,
        errorType: dioException.type.name,
        message: dioException.response?.data.toString() ??
            dioException.message ??
            '',
        code: dioException.response?.statusCode ?? outOfScopeErrorCode,
      );
    } catch (e) {
      return NetworkResponseModel(
        error: true,
        errorType: localErrorType,
        message: e.toString(),
        code: localErrorCode,
      );
    }
  }
}
