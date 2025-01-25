import 'package:daiv/module/notification_all/data/model/get_notification_model.dart';

abstract class NotificationRepo {
  Future<NotificationModel> getAllNotifications(String type);
}
