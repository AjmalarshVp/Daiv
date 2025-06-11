import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/auth_service.dart';
import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/authentication/domain/auth_repository.dart';
import 'package:daiv/module/authentication/model/sign_in_req_model.dart';
import 'package:daiv/module/authentication/model/sign_in_res_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_new_user_req_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_old_user_req_model.dart';
import 'package:daiv/module/authentication/model/verify_otp_old_user_res_model.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';

part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthApi signInApi;

  AuthBloc({required this.signInApi}) : super(AuthLogInState()) {
    on<InitiateAuthEvent>(_initiate);
    on<GetOtpEvent>(_getOtp);
    on<TryLetterEvent>(_tryLetterAgain);
    on<VerifyOtpEvent>(_verifyOtp);
    on<GoToEvent>(_goTo);
  }

  _initiate(InitiateAuthEvent event, Emitter<AuthState> emit) {
    emit(AuthLogInState());
  }

  _getOtp(GetOtpEvent event, Emitter<AuthState> emit) async {
    try {
      emit(OtpSendingState());
      SignInResModel response = await signInApi.signIn(SignInReqModel(
          countryCode: event.countryCode, phoneNumber: event.phoneNumber));
      emit(
        AuthOtpState(
          data: response,
          phoneNumber: event.phoneNumber,
          countryCode: event.countryCode,
        ),
      );
    } on NetworkResponseModel catch (e) {
      String message;
      if (e.code == 417) {
        message = 'User has been registered already as: Temple Agent';
      } else {
        message = e.message;
      }
      emit(GetOtpErrorState(errorMessage: message));
    }
  }

  _verifyOtp(VerifyOtpEvent event, Emitter<AuthState> emit) async {
    bool isChecking = true;
    if (event.otp.length == 4 && isChecking) {
      isChecking = false;
      try {
        // emit(OtpVerifyingState());

        if (event.isOldUser) {
          VerifyOtpOldUserResModel response = await signInApi.verifyOtpOldUser(
              VerifyOtpOldUserReqModel(
                  phoneNumber: event.phoneNumber,
                  otp: event.otp,
                  countryCode: event.countryCode));
          final SecureStorage prefs = SecureStorage();

          await prefs.write(
              key: SecureStorageEnum.token.name, value: response.accessToken);
          await prefs.write(
              key: SecureStorageEnum.refreshTokenId.name,
              value: response.refreshTokenId);
          await prefs.write(
              key: SecureStorageEnum.expiry.name,
              value: response.expiry.toString());
          await prefs.write(
              key: SecureStorageEnum.placeSelected.name,
              value: event.languageSelected.toString());
          AuthService.setLoginStatus(true);

          await Future.delayed(const Duration(milliseconds: 100));
          emit(VerificationSuccessState(
            isOldUser: event.isOldUser,
            phoneNumber: event.phoneNumber,
          ));
        } else {
          await signInApi.verifyOtpNewUser(
            VerifyOtpNewUserReqModel(
              phoneNumber: '${event.countryCode}${event.phoneNumber}',
              otp: event.otp,
            ),
          );

          await Future.delayed(const Duration(milliseconds: 100));
          emit(VerificationSuccessState(
            isOldUser: event.isOldUser,
            phoneNumber: event.phoneNumber,
          ));
        }
      } on NetworkResponseModel catch (e) {
        if (e.code == 417) {
          String? token =
              await SecureStorage().read(key: SecureStorageEnum.token.name);
          if (token == null || token.isEmpty) {
            emit(
              InvalidOtp(
                data: SignInResModel(
                  userExists: event.isOldUser,
                  languageCode: event.languageSelected,
                ),
                phoneNumber: event.phoneNumber,
                otp: event.otp,
                countryCode: event.countryCode,
              ),
            );
          }
        } else {
          emit(TryAgainState(errorMessage: e.message));
        }
      }
      isChecking = false;
    } else {
      // emit(InvalidOtp(
      //     data: SignInResModel(
      //         userExists: event.isOldUser,
      //         languageCode: event.languageSelected),
      //     phoneNumber: event.phoneNumber,
      //     otp: event.otp,
      //     countryCode: event.countryCode));
    }
  }

  _tryLetterAgain(TryLetterEvent event, Emitter<AuthState> emit) {
    emit(TryAgainState(errorMessage: ''));
  }

  _goTo(GoToEvent event, Emitter<AuthState> emit) async {
    await Future.delayed(const Duration(seconds: 3));
    emit(GoToState());
  }
}
