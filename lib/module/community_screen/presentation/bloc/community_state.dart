part of 'community_bloc.dart';

sealed class CommunityState {}

final class CommunityInitialState extends CommunityState {}

final class CommunitiesLoadingState extends CommunityState {}

final class CommunityFetchedState extends CommunityState {
  final CommunityTempleModel communities;

  CommunityFetchedState(this.communities);
}

final class ErrorFetchingCommunityState extends CommunityState {
  final String error;

  ErrorFetchingCommunityState(this.error);
}

final class CommunityJoinedState extends CommunityState {
  final bool isJoin;

  CommunityJoinedState(this.isJoin);
}

final class CommunityPostsFetchedState extends CommunityState {
  final CommunityPostsModel communityPosts;

  CommunityPostsFetchedState(this.communityPosts);
}

final class ErrorLoadingCommunityPostsState extends CommunityState {
  final String error;

  ErrorLoadingCommunityPostsState(this.error);
}

final class CommunityPostLikedState extends CommunityState {
  final bool isLiked;

  CommunityPostLikedState(this.isLiked);
}
