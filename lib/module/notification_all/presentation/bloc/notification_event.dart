part of 'notification_bloc.dart';

sealed class NotificationEvent {}

class GetNotification extends NotificationEvent {
  GetNotification();
}
