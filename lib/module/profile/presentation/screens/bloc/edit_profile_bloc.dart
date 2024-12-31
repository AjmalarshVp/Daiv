import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/domain/aa_i_profile_repository.dart';
import '../../../data/domain/aa_profile_repository_impl.dart';

import 'edit_profile_event.dart';
import 'edit_profile_state.dart';


class PhOtpSentBloc extends Bloc<PhOtpSentEvent, PhOtpSentState> {
  final IPhOtpSentRepository repository;

  PhOtpSentBloc(this.repository) : super(PhOtpSentInitialState()) {
    on<SendOtp>(_onSendOtp);
  }

  Future<void> _onSendOtp(SendOtp event, Emitter<PhOtpSentState> emit) async {
    emit(PhOtpSentLoadingState());
    try {
      final otpSent = await repository.sendOtp(
        countryCode: event.countryCode,
        phoneNumber: event.phoneNumber,
      );
      emit(PhOtpSentSuccessState(otpSent: otpSent));
    } catch (e) {
      emit(PhOtpSentErrorState(message: e.toString()));
    }
  }
}






class PhoneVerificationBloc extends Bloc<PhoneVerificationEvent, PhoneVerificationState> {
  final IPhoneVerificationRepository repository;

  PhoneVerificationBloc(this.repository) : super(PhoneVerificationInitialState()) {
    on<VerifyPhone>(_onVerifyPhone);
  }

  Future<void> _onVerifyPhone(VerifyPhone event, Emitter<PhoneVerificationState> emit) async {
    emit(PhoneVerificationLoadingState());
    try {
      await repository.verifyPhone(event.request);
      emit(PhoneVerificationSuccessState());
    } catch (e) {
      emit(PhoneVerificationErrorState(e.toString()));
    }
  }
}







class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
  final IUserProfileRepository repository;

  UserProfileBloc(this.repository) : super(UserProfileLoadingState()) {
    on<FetchUserProfileEvent>(_onFetchUserProfile);
  }

  Future<void> _onFetchUserProfile(
      FetchUserProfileEvent event, Emitter<UserProfileState> emit) async {
    emit(UserProfileLoadingState());
    try {
      final userProfile = await repository.fetchUserProfile();
      emit(UserProfileLoadedState(userProfile: userProfile));
    } catch (e) {
      emit(UserProfileErrorState(message: e.toString()));
    }
  }
}




class UserProfilePostBloc extends Bloc<UserProfilePostEvent, UserProfilePostState> {
  final UserProfilePostRepository repository;

  UserProfilePostBloc(this.repository) : super(UserProfilePostInitial());

  @override
  Stream<UserProfilePostState> mapEventToState(UserProfilePostEvent event) async* {
    if (event is UpdateUserProfileEvent) {
      yield UserProfilePostLoading();

      try {
        await repository.updateUserProfile(event.profile);
        yield UserProfilePostSuccess("Profile updated successfully!");
      } catch (e) {
        yield UserProfilePostError("Failed to update profile: $e");
      }
    }
  }
}

