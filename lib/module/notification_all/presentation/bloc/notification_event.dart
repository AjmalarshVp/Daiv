part of 'notification_bloc.dart';

sealed class NotificationEvent {}

class GetNotification extends NotificationEvent {
  final String type;

  GetNotification({required this.type});
}
