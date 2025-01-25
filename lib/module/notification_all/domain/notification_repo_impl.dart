import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/notification_all/data/model/get_notification_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import 'notification_repo.dart';

class NotificationRepoImpl extends NotificationRepo {
  final NetworkService _service = NetworkService();

  @override
  Future<NotificationModel> getAllNotifications(String type) async {
    try {
      NetworkResponseModel model;
      if (type == '') {
        model = await _service.get(
          endpoint: ApiEndPoints.getNotification,
        );
      } else {
        model = await _service
            .get(endpoint: ApiEndPoints.getNotification, queryParameters: {
          'category': type,
        });
      }
      if (model.error) {
        throw model;
      }
      return NotificationModel.fromJson(model.body);
    } catch (e) {
      throw e.toString();
    }
  }
}
