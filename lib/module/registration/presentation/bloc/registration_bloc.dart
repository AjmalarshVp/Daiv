import 'dart:convert';

import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/registration/domain/repositories/registration_repository.dart';
import 'package:daiv/module/registration/model/onboard_req_model.dart';
import 'package:daiv/module/registration/model/onboard_res_model.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'registration_event.dart';
part 'registration_state.dart';

class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  final OnboardApi onboardApi;

  RegistrationBloc({required this.onboardApi}) : super(InitiateRegistration()) {
    on<CreateAccount>(_createAccount);
  }

  void _createAccount(
      CreateAccount event, Emitter<RegistrationState> emit) async {
    if (event.dob.isNotEmpty) {
      if (event.gender.isNotEmpty) {
        try {
          emit(CreatingAccount());
          final OnboardReqModel onboardReq = OnboardReqModel(
              countryCode: event.countryCode,
              phoneNumber: event.phoneNumber.toString(),
              fullName: event.name,
              email: event.email,
              dob: event.dob,
              gender: event.gender,
              platform: event.platform,
              languageCode: event.languageCode);

          OnboardResModel response = await onboardApi.createAccount(onboardReq);

          final SecureStorage prefs = SecureStorage();

          await prefs.write(
              key: SecureStorageEnum.token.name, value: response.accessToken);
          await prefs.write(
              key: SecureStorageEnum.refreshTokenId.name,
              value: response.refreshTokenId);
          await prefs.write(
              key: SecureStorageEnum.expiry.name,
              value: response.expiry.toString());

          emit(AccountCreated());
        } on NetworkResponseModel catch (e) {
          print('error is ${e.message}');
          int messageStart = e.message.indexOf('message:') + 8;
          int messageEnd = e.message.indexOf(',', messageStart);
          String message = e.message.substring(messageStart, messageEnd).trim();
          emit(Error(errorMessage: message));
        }
      }
    }
  }
}
