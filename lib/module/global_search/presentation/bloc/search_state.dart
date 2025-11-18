part of 'search_bloc.dart';

sealed class SearchState extends Equatable {
  @override
  List<Object> get props => [];
}

class SearchInitial extends SearchState {}

class SetFilterState extends SearchState {
  final String id;

  SetFilterState({required this.id});
}

class RemoveFilterState extends SearchState {
  RemoveFilterState();
}

final class VideoListState extends SearchState {
  final List<SearchVideoModel> video;

  VideoListState({required this.video});
}

final class BookListState extends SearchState {
  final List<BookSearch> book;

  BookListState({required this.book});
}

final class MusicListState extends SearchState {
  final List<SearchMusicModel> music;

  MusicListState({required this.music});
}

final class CommunityPostsListState extends SearchState {
  final List<CommunityPost> communityPosts;

  CommunityPostsListState({required this.communityPosts});
}

final class SevaListState extends SearchState {
  final List<SevaContent> sevaList;
  SevaListState({required this.sevaList});
}

final class SearchingState extends SearchState {}
