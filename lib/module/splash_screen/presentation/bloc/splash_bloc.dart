import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/splash_screen/data/refresh_token_model.dart';
import 'package:daiv/module/splash_screen/domain/i_refresh_token_repository.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final IRefreshTokenRepository _refreshTokenRepository;
  SplashBloc(this._refreshTokenRepository) : super(InitialState()) {
    on<CheckActiveSession>(_checkActiveSession);
  }

  void _checkActiveSession(
      CheckActiveSession event, Emitter<SplashState> emit) async {
    final SecureStorage prefs = SecureStorage();
    int expiry =
        int.parse(await prefs.read(key: SecureStorageEnum.expiry.name) ?? "0");
    if (expiry != 0) {
      int currentMilliSecSinceEpoch = DateTime.now().millisecondsSinceEpoch;
      if (currentMilliSecSinceEpoch < (expiry - 1000000)) {
        await Future.delayed(const Duration(seconds: 1));
        emit(SessionActive());
      } else {
        try {
          String? refreshTokenId =
              await prefs.read(key: SecureStorageEnum.refreshTokenId.name);
          RefreshTokenResModel response =
              await _refreshTokenRepository.refreshToken(refreshTokenId ?? '');
          await prefs.write(
              key: SecureStorageEnum.token.name, value: response.accessToken);
          await prefs.write(
              key: SecureStorageEnum.refreshTokenId.name,
              value: response.refreshTokenId);
          await prefs.write(
              key: SecureStorageEnum.expiry.name,
              value: response.expiry.toString());
          emit(SessionActive());
        } catch (e) {
          // handle error if needed.
          print(e.toString());
          return emit(NoActiveSession());
        }
      }
    } else {
      await Future.delayed(const Duration(seconds: 1));
      emit(NoActiveSession());
    }
  }
}
