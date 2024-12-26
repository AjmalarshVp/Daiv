import '../../../data/models/astro_event_calender_model.dart';

abstract class AstroCalendarState {}

class AstroCalendarLoadingState extends AstroCalendarState {}

class AstroCalendarLoadedState extends AstroCalendarState {
  final AstroCalendar calendar;

  AstroCalendarLoadedState({required this.calendar});
}

class AstroCalendarErrorState extends AstroCalendarState {
  final String message;

  AstroCalendarErrorState({required this.message});
}
