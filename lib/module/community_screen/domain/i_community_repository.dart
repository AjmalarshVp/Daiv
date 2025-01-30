import 'package:daiv/module/community_screen/data/community_posts_model.dart';
import 'package:daiv/module/community_screen/data/community_temple_model.dart';

abstract interface class ICommunityRepository{
  Future<CommunityTempleModel> getCommunities({int? currPage});
  Future<bool> joinCommunity(String commId);
  Future<CommunityPostsModel> getCommunityDetails(String templeId);
  Future<bool> likeCommunityPost(String communityPostId);
}