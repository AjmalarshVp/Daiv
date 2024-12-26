abstract class AstroCalendarEvent {}

class FetchAstroCalendarEvent extends AstroCalendarEvent {
  final String date;

  FetchAstroCalendarEvent(this.date);
}
