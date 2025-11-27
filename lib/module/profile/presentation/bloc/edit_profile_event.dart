import 'package:daiv/module/profile/data/model/product_order_details.dart';

import '../../data/model/ph_otp_verify_model.dart';
import '../../data/model/user_profile_post_model.dart';

abstract class ProfileEvent {}

class SendOtpEvent extends ProfileEvent {
  final String countryCode;
  final String phoneNumber;

  SendOtpEvent({required this.countryCode, required this.phoneNumber});
}

class VerifyPhoneEvent extends ProfileEvent {
  final PhoneVerificationRequest request;

  VerifyPhoneEvent(this.request);
}

class VerifyEmailEvent extends ProfileEvent {
  VerifyEmailEvent();
}

class FetchUserProfileEvent extends ProfileEvent {}

class UpdateUserProfileEvent extends ProfileEvent {
  final UserProfilePost profile;

  UpdateUserProfileEvent(this.profile);
}

final class GetAllCoinsEvent extends ProfileEvent {}

final class GetUserProfileEvent extends ProfileEvent {}

final class GetFollowersAndFollowingEvent extends ProfileEvent {}

final class GetAllGeneralUsersEvent extends ProfileEvent {
  final int page;
  final int size;

  GetAllGeneralUsersEvent({required this.size, required this.page});
}

final class GetAllMudrasHistoryEvent extends ProfileEvent {}

final class GetAllFollowersEvent extends ProfileEvent {}

final class GetAllFollowingEvent extends ProfileEvent {}

final class ToggleFollow extends ProfileEvent {
  final int userId;
  final bool isFollowing;
  final bool isFollower;

  ToggleFollow(
      {required this.userId,
      this.isFollower = false,
      this.isFollowing = false});
}

final class GetOtherUserProfileEvent extends ProfileEvent {
  final int id;

  GetOtherUserProfileEvent(this.id);
}

class FetchUserOrderList extends ProfileEvent {}

class FetchSevaOrderDetails extends ProfileEvent {
  final int id;

  FetchSevaOrderDetails({required this.id});
}

class FetchProductOrderDetails extends ProfileEvent {
  final int id;

  FetchProductOrderDetails({required this.id});
}

class GetBookedPujariDetails extends ProfileEvent {
  final int id;

  GetBookedPujariDetails({required this.id});
}

class GetBookedPujaDetails extends ProfileEvent {
  final int id;

  GetBookedPujaDetails({required this.id});
}

class CancelPuja extends ProfileEvent {
  final int id;

  CancelPuja({required this.id});
}

class EmailVerified extends ProfileEvent {
  final String value;

  EmailVerified({required this.value});
}

class FeedBackEvent extends ProfileEvent{
  final FeedbackProductQuery item;
  FeedBackEvent({required this.item});
}
