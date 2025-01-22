part of 'community_bloc.dart';

sealed class CommunityEvent {}

final class GetCommunityEvent extends CommunityEvent {}

final class JoinCommunityEvent extends CommunityEvent {
  final String commId;

  JoinCommunityEvent(this.commId);
}

final class GetCommunityPostsEvent extends CommunityEvent {
  final String templeId;

  GetCommunityPostsEvent(this.templeId);
}

final class LikeCommunityPostEvent extends CommunityEvent {
  final String commPostId;

  LikeCommunityPostEvent(this.commPostId);
}
