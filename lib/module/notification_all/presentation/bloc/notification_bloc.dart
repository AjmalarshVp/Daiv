import 'dart:math';

import 'package:daiv/module/notification_all/data/model/get_notification_model.dart';
import 'package:daiv/module/notification_all/domain/notification_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  late NotificationRepo repository;

  NotificationBloc(this.repository) : super(NotificationInitialState()) {
    on<GetNotification>(_getNotification);
  }

  _getNotification(
      GetNotification event, Emitter<NotificationState> emit) async {
    try {
      NotificationModel data = await repository.getAllNotifications(event.type);

      emit(AllNotificationState(data: data));
    } catch (e) {
      //
    }
  }
}
