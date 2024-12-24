part of 'community_bloc.dart';

sealed class CommunityEvent{}

final class GetCommunityEvent extends CommunityEvent{}

final class JoinCommunityEvent extends CommunityEvent{
  final String commId;

  JoinCommunityEvent(this.commId);
}