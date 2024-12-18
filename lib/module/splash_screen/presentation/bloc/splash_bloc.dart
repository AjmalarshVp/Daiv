import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(InitialState()) {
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
        emit(NoActiveSession());
      }
    } else {
      await Future.delayed(const Duration(seconds: 1));
      emit(NoActiveSession());
    }
  }
}
