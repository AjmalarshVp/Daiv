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
  String name = '';
  String email = '';
  String gender = '';

  RegistrationBloc({required this.onboardApi}) : super(InitiateRegistration()) {
    on<GetNameEvent>(_getName);
    on<GetGenderEvent>(_getGender);
    on<GetBODEvent>(_getDOB);
    on<CreateAccount>(_createAccount);
  }

  _getName(GetNameEvent event, Emitter<RegistrationState> emit) {
    emit(InitiateRegistration());
  }

  _getGender(GetGenderEvent event, Emitter<RegistrationState> emit) {
    name = event.name;
    email = event.email;
    emit(GenderState());
  }

  _getDOB(GetBODEvent event, Emitter<RegistrationState> emit) {
    gender = event.gender;
    emit(SelectDOBState());
  }

  void _createAccount(
      CreateAccount event, Emitter<RegistrationState> emit) async {
    if (event.dob.isNotEmpty) {
      if (gender.isNotEmpty) {
        try {
          emit(CreatingAccount());

          final OnboardReqModel onboardReq = OnboardReqModel(
            // inviteCode: (event.inviteCode?.isNotEmpty == true)
            //     ? event.inviteCode
            //     : null,
            countryCode: event.countryCode,
            phoneNumber: event.phoneNumber.toString(),
            fullName: name,
            email: email,
            dob: event.dob,
            platform: event.platform,
            gender: gender,
          );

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
          emit(Error(errorMessage: e.message));
        }
      }
    }
  }
}
