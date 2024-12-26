import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/i_calendar_event_repository.dart';
import 'calendar_event_event.dart';
import 'calendar_event_state.dart';

class AstroCalendarBloc extends Bloc<AstroCalendarEvent, AstroCalendarState> {
  final IAstroCalendarRepository repository;

  AstroCalendarBloc(this.repository) : super(AstroCalendarLoadingState()) {
    on<FetchAstroCalendarEvent>(_onFetchAstroCalendar);
  }

  // Future<void> _onFetchAstroCalendar(
  //     FetchAstroCalendarEvent event, Emitter<AstroCalendarState> emit) async {
  //   emit(AstroCalendarLoadingState());
  //   try {
  //     final calendar = await repository.fetchAstroCalendar(event.date);
  //     emit(AstroCalendarLoadedState(calendar: calendar));
  //   } catch (e) {
  //     emit(AstroCalendarErrorState(message: e.toString()));
  //   }
  // }



  Future<void> _onFetchAstroCalendar(
      FetchAstroCalendarEvent event, Emitter<AstroCalendarState> emit) async {
    emit(AstroCalendarLoadingState());
    try {
      final calendar = await repository.fetchAstroCalendar(event.date);
      print('Fetched calendar data: ${calendar.content}');
      emit(AstroCalendarLoadedState(calendar: calendar));
    } catch (e) {
      print('Error fetching data: $e');
      emit(AstroCalendarErrorState(message: e.toString()));
    }
  }

}

