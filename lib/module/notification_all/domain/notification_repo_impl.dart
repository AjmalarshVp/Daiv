import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/notification_all/data/model/get_notification_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import 'notification_repo.dart';

class NotificationRepoImpl extends NotificationRepo {
  final NetworkService _service = NetworkService();

  @override
  Future<NotificationModel> getAllNotifications() async {
    try {
      NetworkResponseModel model = await _service.get(
        endpoint: ApiEndPoints.getNotification,
      );
      if (model.error) {
        throw model;
      }
      return NotificationModel.fromJson(model.body);
    } catch (e) {
      throw e.toString();
    }
  }
}
