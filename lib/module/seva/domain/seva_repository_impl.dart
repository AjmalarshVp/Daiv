import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/seva/data/seva_model.dart';
import 'package:daiv/module/seva/domain/i_seva_repository.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

final class SevaRepositoryImpl implements ISevaRepository {
  final _networkService = NetworkService();

  @override
  Future<SevaModel> getItemsByType({required String itemType}) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByItem,
      queryParameters: {
        'itemType': itemType,
      },
    );
    return SevaModel.fromJson(res.body);
  }
}
