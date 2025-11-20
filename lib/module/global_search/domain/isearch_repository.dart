import 'package:daiv/module/global_search/data/searc_video_model.dart';
import 'package:daiv/module/global_search/data/search_community_model.dart';
import 'package:daiv/module/global_search/data/search_music_model.dart';

import '../../favourites/data/video_model.dart';
import '../../seva/data/models/explore_temple_model.dart';
import '../data/search_book_model.dart';

abstract interface class ISearchRepository {
  Future<List<SearchVideoModel>?> getVideo(String text);
  Future<List<BookSearch>?> getBook(String text);
  Future<List<SearchMusicModel>?> getMusic(String text);
  Future<List<CommunityPost>?> getCommunityPosts(String text);
  Future<List<SevaContent>?> getSevaContent(String text);
}
