import 'package:daiv/module/notification_all/domain/notification_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  late NotificationRepo repository;

  NotificationBloc() : super(NotificationInitialState()) {
    on<GetNotification>(_getNotification);
  }

  _getNotification(GetNotification event, Emitter<NotificationState> state) {
    final data = repository.getAllNotifications();

    emit(AllNotificationState());
  }
}
