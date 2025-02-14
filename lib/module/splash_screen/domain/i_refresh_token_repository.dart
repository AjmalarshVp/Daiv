import 'package:daiv/module/splash_screen/data/refresh_token_model.dart';

abstract interface class IRefreshTokenRepository {
  Future<RefreshTokenResModel> refreshToken(String token);
}
