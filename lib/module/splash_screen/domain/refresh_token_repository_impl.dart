import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/splash_screen/data/refresh_token_model.dart';
import 'package:daiv/module/splash_screen/domain/i_refresh_token_repository.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

final class RefreshTokenRepositoryImpl implements IRefreshTokenRepository {
  final networkService = NetworkService();

  @override
  Future<RefreshTokenResModel> refreshToken(String token) async {
    NetworkResponseModel response = await networkService.post(
      endpoint: ApiEndPoints.refreshToken,
      data: {
        "token": token,
      },
    );
    if (response.error) {
      throw response;
    }

    return RefreshTokenResModel.fromJson(response.body);
  }
}
