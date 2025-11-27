import 'dart:math';

import 'package:daiv/module/profile/data/model/follower_model.dart';
import 'package:daiv/module/profile/data/model/followers_following_model.dart';
import 'package:daiv/module/profile/data/model/following_model.dart';
import 'package:daiv/module/profile/data/model/general_users_model.dart';
import 'package:daiv/module/profile/data/model/mudras_history_model.dart';
import 'package:daiv/module/profile/data/model/order_list.dart';
import 'package:daiv/module/profile/data/model/other_user_profile_model.dart';
import 'package:daiv/module/profile/data/model/product_order_details.dart';
import 'package:daiv/module/profile/data/model/puja_order_detail.dart';
import 'package:daiv/module/profile/data/model/pujari_booked_model.dart';
import 'package:daiv/module/profile/data/model/seva_details_model.dart';
import 'package:daiv/module/profile/data/model/total_coins_model.dart';
import 'package:equatable/equatable.dart';

import '../../data/model/ph_otp_model.dart';
import '../../data/model/user_profile_get_model.dart';

abstract class ProfileState extends Equatable {
  @override
  List<Object> get props => [];
}

class PhOtpSentInitialState extends ProfileState {}

class PhOtpSentLoadingState extends ProfileState {}

class PhOtpSentSuccessState extends ProfileState {
  final PhOtpSent otpSent;

  PhOtpSentSuccessState({required this.otpSent});
}

class PhOtpSentErrorState extends ProfileState {
  final String message;

  PhOtpSentErrorState({required this.message});
}

class PhoneVerificationInitialState extends ProfileState {}

class PhoneVerificationLoadingState extends ProfileState {}

class PhoneVerificationSuccessState extends ProfileState {
  final String number;

  PhoneVerificationSuccessState({required this.number});
}

class PhoneVerificationErrorState extends ProfileState {
  final String message;

  PhoneVerificationErrorState(this.message);
}

class UserProfileLoadingState extends ProfileState {}

class UserProfileLoadedState extends ProfileState {
  final UserProfileModel userProfile;

  UserProfileLoadedState({required this.userProfile});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class UserProfileErrorState extends ProfileState {
  final String message;

  UserProfileErrorState({required this.message});
}

class UserProfilePostInitial extends ProfileState {}

class UserProfilePostLoading extends ProfileState {}

class UserProfilePostSuccess extends ProfileState {
  final String message;

  UserProfilePostSuccess(this.message);
}

class UserProfilePostError extends ProfileState {
  final String error;

  UserProfilePostError(this.error);
}

class VerificationMailSent extends ProfileState {
  final bool error;

  VerificationMailSent(this.error);

  @override
  List<Object> get props => [error];
}

final class AllCoinsFetchedState extends ProfileState {
  final TotalCoinsModel coins;

  AllCoinsFetchedState(this.coins);
}

final class ErrorLoadingUserProfileState extends ProfileState {
  final String error;

  ErrorLoadingUserProfileState(this.error);
}

final class FollowersAndFollowingCountFetchedState extends ProfileState {
  final FollowersFollowingModel followersFollowingModel;

  FollowersAndFollowingCountFetchedState(this.followersFollowingModel);

  @override
  List<Object> get props => [Random().nextDouble()];
}

final class AllGeneralUsersFetchedState extends ProfileState {
  final GeneralUserModel generalUsers;

  AllGeneralUsersFetchedState(this.generalUsers);
}

final class MudrasHistoryFetchedState extends ProfileState {
  final MudrasHistoryModel history;

  MudrasHistoryFetchedState(this.history);
}

final class ToggleFollowState extends ProfileState {
  final bool toggle;
  final int userId;
  final bool isFollowing;
  final bool isFollower;

  ToggleFollowState(
      {required this.toggle,
      required this.userId,
      this.isFollowing = false,
      this.isFollower = false});
}

final class ToggleLoading extends ProfileState {
  final int userId;
  final bool isFollowing;
  final bool isFollower;

  ToggleLoading(
      {required this.userId,
      this.isFollower = false,
      this.isFollowing = false});
}

final class ToggleHideLoading extends ProfileState {}

final class FollowerListState extends ProfileState {
  final List<FollowerDataModel> followerDataModel;

  FollowerListState({required this.followerDataModel});
}

final class FollowingListState extends ProfileState {
  final List<FollowingDataModel> followerDataModel;

  FollowingListState({required this.followerDataModel});
}

final class OtherProfileFetchedState extends ProfileState {
  final OtherUserProfileModel others;

  OtherProfileFetchedState({required this.others});
}

final class GetUserOrderListState extends ProfileState {
  final List<OrderDatum> data;

  GetUserOrderListState({required this.data});
}

class ProductDetailsLoaded extends ProfileState {
  final ProductOrderDetails details;

  ProductDetailsLoaded({required this.details});
}

class SevaDetailsLoaded extends ProfileState {
  final OrderDetails sevaDetails;

  SevaDetailsLoaded({required this.sevaDetails});
}

class BookedPujariDetailState extends ProfileState {
  final PujariBookedModel pujariDetails;

  BookedPujariDetailState({required this.pujariDetails});
}

class BookedPujaDetailState extends ProfileState {
  final PujaOrderDetails pujaDetails;

  BookedPujaDetailState({required this.pujaDetails});
}

class CancelBookedPujaState extends ProfileState {
  final bool pujaStatus;

  CancelBookedPujaState({required this.pujaStatus});
}

class SevaDetailsError extends ProfileState {}

class SevaDetailsLoading extends ProfileState {}

class ProductDetailsLoading extends ProfileState {}
class EmailVerifiedState extends ProfileState {
}
class ProductFeedBackAdded extends ProfileState{
  final bool feedbackStatus;
  ProductFeedBackAdded({required this.feedbackStatus});
}
