import 'package:daiv/module/favourites/data/video_model.dart';
import 'package:daiv/module/global_search/data/searc_video_model.dart';
import 'package:daiv/module/global_search/data/search_book_model.dart';
import 'package:daiv/module/global_search/data/search_community_model.dart';
import 'package:daiv/module/seva/data/models/explore_temple_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/search_music_model.dart';
import '../../domain/isearch_repository.dart';

part 'search_event.dart';

part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final ISearchRepository searchRepository;

  List<SearchVideoModel>? videoList = [];
  List<BookSearch>? bookList = [];
  List<SearchMusicModel>? musicList = [];
  List<CommunityPost>? commPostsList = [];
  List<SevaContent>? sevaContent = [];
  String filterIndex = '';

  SearchBloc(this.searchRepository) : super(SearchInitial()) {
    on<SetFilterEvent>(_setFilterEvent);
    on<RemoveFilterEvent>(_removeFilterEvent);
    on<SearchDataEvent>(getSearch);
  }

  _setFilterEvent(SetFilterEvent event, Emitter<SearchState> emit) {
    filterIndex = event.id;
    emit(SetFilterState(id: filterIndex));
  }

  _removeFilterEvent(RemoveFilterEvent event, Emitter<SearchState> emit) {
    filterIndex = '';
    emit(RemoveFilterState());
  }

  Future<void> getSearch(
      SearchDataEvent event, Emitter<SearchState> emit) async {
    videoList?.clear();
    emit(SearchingState());
    try {
      final results = await Future.wait([
        _fetchVideo(event.searchText),
        _fetchBook(event.searchText),
        _fetchMusic(event.searchText),
        _fetchCommPosts(event.searchText),
        _fetchSevaList(event.searchText),
      ]);

      videoList = results[0] as List<SearchVideoModel>?;
      bookList = results[1] as List<BookSearch>?;
      musicList = results[2] as List<SearchMusicModel>?;
      commPostsList = results[3] as List<CommunityPost>?;
      sevaContent = results[4] as List<SevaContent>?;

      emit(VideoListState(video: videoList ?? []));
      emit(BookListState(book: bookList ?? []));
      emit(MusicListState(music: musicList ?? []));
      emit(CommunityPostsListState(communityPosts: commPostsList ?? []));
      emit(SevaListState(sevaList: sevaContent ?? []));
    } catch (e) {
      print('An unexpected error occurred: $e');
    }
  }

  Future<List<SearchVideoModel>?> _fetchVideo(String searchText) async {
    try {
      return await searchRepository.getVideo(searchText);
    } catch (e) {
      print('Error fetching videos: $e');
      return null;
    }
  }

  Future<List<BookSearch>?> _fetchBook(String searchText) async {
    try {
      return await searchRepository.getBook(searchText);
    } catch (e) {
      print('Error fetching books: $e');
      return null;
    }
  }

  Future<List<SearchMusicModel>?> _fetchMusic(String searchText) async {
    try {
      return await searchRepository.getMusic(searchText);
    } catch (e) {
      print('Error fetching songs: $e');
      return null;
    }
  }

  Future<List<CommunityPost>?> _fetchCommPosts(String searchText) async {
    try {
      return await searchRepository.getCommunityPosts(searchText);
    } catch (e) {
      return null;
    }
  }

  Future<List<SevaContent>?> _fetchSevaList(String searchText) async {
    try {
      return await searchRepository.getSevaContent(searchText);
    } catch (e) {
      print('Error fetching videos: $e');
      return null;
    }
  }
}
