// import 'package:daiv/core/network/network_service.dart';
// import 'package:daiv/module/help_center/data/model/faq_model.dart';
// import 'package:daiv/module/help_center/domain/i_help_center_repository.dart';
// import 'package:daiv/utils/constants/api_end_points.dart';
//
// class HelpCenterRepositoryImpl implements IHelpCenterRepository {
//   final _networkService = NetworkService();
//
//   @override
//   Future<FaqModel> getFaqs() async {
//     final response = await _networkService.get(endpoint: ApiEndPoints.getFaq);
//     return FaqModel.fromJson(response.body);
//   }
// }

import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/help_center/data/model/faq_model.dart';
import 'package:daiv/module/help_center/domain/i_help_center_repository.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

class HelpCenterRepositoryImpl implements IHelpCenterRepository {
  final _networkService = NetworkService();

  @override
  Future<FaqModel> getFaqs() async {
    try {
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getFaq,
      );

      print(
          '<=============================================================================================================>');
      print('Response Body: ${ApiEndPoints.getFaq} ');

      print('Response Body: ${response.body}');
      print('Response Body: ${response.message}');

      return FaqModel.fromJson(response.body);
    } catch (e) {
      print('Error wn network call: $e');
      rethrow;
    }
  }
}
