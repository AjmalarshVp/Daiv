import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/domain/profile_repository_impl.dart'; // Import unified repository
import 'edit_profile_event.dart';
import 'edit_profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository profileRepository; // Unified repository

  ProfileBloc({
    required this.profileRepository,
  }) : super(PhOtpSentInitialState()) {
    on<ProfileEvent>(_onProfileEvent);
    on<VerifyEmailEvent>(_verifyEmailEvent);
  }

  Future<void> _onProfileEvent(
      ProfileEvent event, Emitter<ProfileState> emit) async {
    if (event is SendOtpEvent) {
      emit(PhOtpSentLoadingState());
      try {
        // Sending OTP
        final otpSent = await profileRepository.sendOtp(
          countryCode: event.countryCode,
          phoneNumber: event.phoneNumber,
        );
        emit(PhOtpSentSuccessState(otpSent: otpSent));
      } catch (e) {
        print('Error while sending OTP: $e');

        emit(PhOtpSentErrorState(message: e.toString()));
      }
    } else if (event is VerifyPhoneEvent) {
      emit(PhoneVerificationLoadingState());
      try {
        await profileRepository.verifyPhone(event.request);
        emit(PhoneVerificationSuccessState());
      } catch (e) {
        emit(PhoneVerificationErrorState(e.toString()));
      }
    } else if (event is FetchUserProfileEvent) {
      emit(UserProfileLoadingState());
      try {
        final userProfile = await profileRepository.fetchUserProfile();
        emit(UserProfileLoadedState(userProfile: userProfile));
      } catch (e) {
        emit(UserProfileErrorState(message: e.toString()));
      }
    } else if (event is UpdateUserProfileEvent) {
      emit(UserProfilePostLoading());
      try {
        await profileRepository.updateUserProfile(event.profile);
        emit(UserProfilePostSuccess("Profile updated successfully!"));
      } catch (e) {
        emit(UserProfilePostError("Failed to update profile: $e"));
      }
    }
  }

  _verifyEmailEvent(VerifyEmailEvent event, Emitter<ProfileState> emit) async {
    bool res = await profileRepository.verifyEmail();

    emit(VerificationMailSent(res));
  }
}
