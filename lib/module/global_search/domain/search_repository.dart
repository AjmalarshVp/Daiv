import 'package:daiv/module/favourites/data/video_model.dart';
import 'package:daiv/module/global_search/data/searc_video_model.dart';
import 'package:daiv/module/global_search/data/search_book_model.dart';
import 'package:daiv/module/global_search/data/search_community_model.dart';
import 'package:daiv/module/global_search/data/search_music_model.dart';

import '../../../core/network/network_service.dart';
import '../../../utils/constants/api_end_points.dart';
import '../../seva/data/models/explore_temple_model.dart';
import 'isearch_repository.dart';

class SearchRepository implements ISearchRepository {
  final networkService = NetworkService();

  @override
  Future<List<SearchVideoModel>?> getVideo(String text) async {
    final response = await networkService.get(
      endpoint: ApiEndPoints.searchVideo,
      queryParameters: {"searchTerm": text, "languageCode": "en_US"},
    );
    if (response.error) {
      return [];
    }
    VideoSearchModel search = VideoSearchModel.fromJson(response.body);
    List<SearchVideoModel>? searchData = search.content;
    return searchData;
  }

  @override
  Future<List<BookSearch>?> getBook(String text) async {
    final response = await networkService.get(
      endpoint: ApiEndPoints.searchBook,
      queryParameters: {"bookNameOrAuthorName": text, "languageCode": "en_US"},
    );
    if (response.error) {
      return [];
    }
    BookSearchModel search = BookSearchModel.fromJson(response.body);
    List<BookSearch>? searchData = search.content;
    return searchData;
  }

  @override
  Future<List<SearchMusicModel>?> getMusic(String text) async {
    final response = await networkService.get(
      endpoint: ApiEndPoints.searchMusic,
      queryParameters: {"query": text, "languageCode": "en_US"},
    );
    if (response.error) {
      return [];
    }
    MusicSearchModel search = MusicSearchModel.fromJson(response.body);
    List<SearchMusicModel>? searchData = search.content;
    return searchData;
  }

  @override
  Future<List<CommunityPost>?> getCommunityPosts(String text) async {
    final res = await networkService.get(
      endpoint: ApiEndPoints.communityPostSearch,
      queryParameters: {
        'searchTerm': text,
      },
    );
    if (res.error) {
      return [];
    }
    return SearchCommunityModel.fromJson(res.body).content;
  }

  @override
  Future<List<SevaContent>?> getSevaContent(String text) async {
    final res = await networkService.get(
      endpoint: ApiEndPoints.sevaListSearch,
      queryParameters: {
        'searchTerm': text,
      },
    );
    if (res.error) {
      return [];
    }
    return TempleExploreModel.fromJson(res.body).content;
  }
}
