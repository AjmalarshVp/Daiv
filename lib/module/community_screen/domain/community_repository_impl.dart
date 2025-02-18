import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/community_screen/data/community_posts_model.dart';
import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/domain/i_community_repository.dart';
import 'package:daiv/module/language/domain/use_case.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

final class CommunityRepositoryImpl implements ICommunityRepository {
  final _networkService = NetworkService();

  @override
  Future<CommunityTempleModel> getCommunities({int? currPage}) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getCommunities,
      queryParameters: {
        'page': 0,
        'size': 500,
        'languageCode': await LanguageUseCase().checkIfThereAnyLocale(),
      },
    );
    return CommunityTempleModel.fromJson(res.body);
  }

  @override
  Future<bool> joinCommunity(String commId) async {
    final res = await _networkService.put(
      endpoint: '${ApiEndPoints.joinCommunity}/$commId',
    );
    return res.code == 200 && res.body;
  }

  @override
  Future<CommunityPostsModel> getCommunityDetails(String templeId) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getCommunityPosts(templeId),
    );
    return CommunityPostsModel.fromJson(res.body);
  }

  @override
  Future<bool> likeCommunityPost(String communityPostId) async {
    final res = await _networkService.put(
      endpoint: '${ApiEndPoints.likeCommunity}$communityPostId',
    );
    return res.code == 200 && res.body;
  }
}
