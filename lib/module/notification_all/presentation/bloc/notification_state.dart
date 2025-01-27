part of 'notification_bloc.dart';

class NotificationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class NotificationInitialState extends NotificationState {}

class AllNotificationState extends NotificationState {
  final NotificationModel data;

  AllNotificationState({required this.data});

  @override
  List<Object?> get props => [Random().nextDouble()];
}
