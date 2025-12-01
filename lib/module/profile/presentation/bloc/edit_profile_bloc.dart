import 'dart:async';

import 'package:daiv/module/profile/data/model/order_list.dart';
import 'package:daiv/utils/constants/curr_user_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/domain/profile_repository_impl.dart'; // Import unified repository
import 'edit_profile_event.dart';
import 'edit_profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository profileRepository; // Unified repository

  ProfileBloc({
    required this.profileRepository,
  }) : super(PhOtpSentInitialState()) {
    on<ProfileEvent>(_onProfileEvent);
    on<VerifyEmailEvent>(_verifyEmailEvent);
    on<GetAllCoinsEvent>(_getAllCoinsEvent);
    on<FetchUserProfileEvent>(_fetchUserProfileEvent);
    on<GetFollowersAndFollowingEvent>(_getFollowersAndFollowingEvent);
    on<GetAllGeneralUsersEvent>(_getAllGeneralUsersEvent);
    on<GetAllMudrasHistoryEvent>(_getAllMudrasHistoryEvent);
    on<ToggleFollow>(_toggleFollow);
    on<GetAllFollowersEvent>(_getAllFollowersEvent);
    on<GetAllFollowingEvent>(_getAllFollowingEvent);
    on<GetOtherUserProfileEvent>(_getOtherUserProfileEvent);
    on<FetchUserOrderList>(_fetchOrderList);
    on<FetchProductOrderDetails>(_fetchOrderDetails);
    on<FetchSevaOrderDetails>(_fetchSevaOrderDetails);
    on<GetBookedPujariDetails>(_getBookedPujariDetails);
    on<GetBookedPujaDetails>(_getBookedPujaDetails);
    on<FeedBackEvent>(_addFeedBackToProduct);
    on<CancelPuja>(_cancelPuja);
    on<EmailVerified>(emailVerified);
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
        print("otpsent..........fail");
        print(otpSent);
        emit(PhOtpSentSuccessState(otpSent: otpSent));
      } catch (e) {
        // print('Error while sending OTP: $e');
        //
        // emit(PhOtpSentErrorState(message: e.toString()));
        String exceptionMessage = e.toString();

        RegExp regex = RegExp(r'message:\s(.*?),\serrorCode');
        Match? match = regex.firstMatch(exceptionMessage);

        if (match != null) {
          String extractedMessage = match.group(1)!;
          print(extractedMessage);
          emit(PhOtpSentErrorState(message: extractedMessage));
        } else {
          print("Message not found");
          emit(PhOtpSentErrorState(message: exceptionMessage));
        }
      }
    } else if (event is VerifyPhoneEvent) {
      emit(PhoneVerificationLoadingState());
      try {
        await profileRepository.verifyPhone(event.request);
        emit(PhoneVerificationSuccessState(number: event.request.phoneNumber));
      } catch (e) {
        emit(PhoneVerificationErrorState(e.toString()));
      }
    } else if (event is UpdateUserProfileEvent) {
      emit(UserProfilePostLoading());
      try {
        await profileRepository.updateUserProfile(event.profile);
        final res = await profileRepository.fetchUserProfile();
        UserDetails.setUserDetails(
          name: res.fullName ?? '',
          email: res.email ?? '',
          phoneNumber: res.phoneNumber ?? '',
          currLanguage: '',
        );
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

  void _getAllCoinsEvent(
    GetAllCoinsEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(UserProfileLoadingState());
    try {
      final res = await profileRepository.getTotalCoins();
      return emit(AllCoinsFetchedState(res));
    } catch (e) {
      // return emit();
    }
  }

  void _fetchUserProfileEvent(
    FetchUserProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final res = await profileRepository.fetchUserProfile();
      UserDetails.setUserDetails(
        name: res.fullName ?? '',
        email: res.email ?? '',
        phoneNumber: res.phoneNumber ?? '',
        currLanguage: '',
      );
      return emit(UserProfileLoadedState(userProfile: res));
    } catch (e) {
      return emit(ErrorLoadingUserProfileState(e.toString()));
    }
  }

  void _getFollowersAndFollowingEvent(
    GetFollowersAndFollowingEvent event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final res = await profileRepository.getAllFollowersAndFollowing();
      return emit(FollowersAndFollowingCountFetchedState(res));
    } catch (e) {
      return;
    }
  }

  void _getAllGeneralUsersEvent(
    GetAllGeneralUsersEvent event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final res = await profileRepository.getAllGeneralUsers();

      return emit(AllGeneralUsersFetchedState(res));
    } catch (e) {
      return;
    }
  }

  void _getAllMudrasHistoryEvent(
    GetAllMudrasHistoryEvent event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final res = await profileRepository.getAllMudrasHistory();
      emit(MudrasHistoryFetchedState(res));
    } catch (e) {
      return;
    }
  }

  void _getAllFollowersEvent(
    GetAllFollowersEvent event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final res = await profileRepository.getAllFollowers();

      emit(FollowerListState(followerDataModel: res));
    } catch (e) {
      return;
    }
  }

  void _getAllFollowingEvent(
    GetAllFollowingEvent event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final res = await profileRepository.getAllFollowing();
      emit(FollowingListState(followerDataModel: res));
    } catch (e) {
      return;
    }
  }

  void _toggleFollow(
    ToggleFollow event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      emit(ToggleLoading(
          userId: event.userId,
          isFollower: event.isFollower,
          isFollowing: event.isFollowing));
      bool res = await profileRepository.toggleFollow(event.userId);
      emit(ToggleHideLoading());
      emit(ToggleFollowState(
          toggle: res,
          userId: event.userId,
          isFollowing: event.isFollowing,
          isFollower: event.isFollower));
    } catch (e) {
      emit(ToggleHideLoading());
    }
  }

  Future<void> _getOtherUserProfileEvent(
      GetOtherUserProfileEvent event, Emitter<ProfileState> emit) async {
    try {
      final res = await profileRepository.getOtherUserProfile(event.id);
      emit(OtherProfileFetchedState(others: res));
    } catch (e) {
      return;
    }
  }

  Future<void> _fetchOrderList(
      FetchUserOrderList event, Emitter<ProfileState> emit) async {
    try {
      final List<OrderDatum> data = await profileRepository.fetchOrderList();
      emit(GetUserOrderListState(data: data));
    } catch (e) {
      return;
    }
  }

  Future<void> _fetchOrderDetails(
      FetchProductOrderDetails event, Emitter<ProfileState> emit) async {
    emit(ProductDetailsLoading());
    try {
      final data = await profileRepository.fetchProductOrderDetails(event.id);
      print('------------------123421-------${data.deliveryDate}');
      emit(ProductDetailsLoaded(details: data));
    } catch (e) {
      return;
    }
  }

  Future<void> _addFeedBackToProduct(
      FeedBackEvent event, Emitter<ProfileState> emit) async {
    try {
      final data = await profileRepository.rateAProduct(event.item);
      emit(ProductFeedBackAdded(feedbackStatus: data));
    } catch (e) {
      return;
    }
  }

  Future<void> _fetchSevaOrderDetails(
      FetchSevaOrderDetails event, Emitter<ProfileState> emit) async {
    emit(SevaDetailsLoading());
    try {
      final data = await profileRepository.fetchSevaOrderDetails(event.id);
      emit(SevaDetailsLoaded(sevaDetails: data));
    } catch (e) {
      return;
    }
  }

  Future<void> _getBookedPujariDetails(
      GetBookedPujariDetails event, Emitter<ProfileState> emit) async {
    try {
      final data = await profileRepository.fetchBookedPujariDetails(event.id);
      emit(BookedPujariDetailState(pujariDetails: data));
    } catch (e) {
      return;
    }
  }

  Future<void> _getBookedPujaDetails(
      GetBookedPujaDetails event, Emitter<ProfileState> emit) async {
    try {
      final data = await profileRepository.fetchPujaOrderDetails(event.id);
      emit(BookedPujaDetailState(pujaDetails: data));
    } catch (e) {
      return;
    }
  }

  Future<void> _cancelPuja(CancelPuja event, Emitter<ProfileState> emit) async {
    try {
      final data = await profileRepository.cancelPuja(event.id);
      emit(CancelBookedPujaState(pujaStatus: data));
    } catch (e) {
      return;
    }
  }

  Future<void> emailVerified(
      EmailVerified event, Emitter<ProfileState> emit) async {
    final res = await profileRepository.emailVerified(event.value);

    emit(EmailVerifiedState());
  }
}
