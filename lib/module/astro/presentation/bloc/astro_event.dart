
abstract class AstroEvent {}

class FetchAstroPanchangEvent extends AstroEvent {
  final String date;
  FetchAstroPanchangEvent(this.date);
}

class FetchAstroPredictionEvent extends AstroEvent {
  final String zodiac;
  final String date;
  FetchAstroPredictionEvent({required this.zodiac, required this.date});
}

class FetchAstroCalendarEvent extends AstroEvent {
  final String date;
  FetchAstroCalendarEvent(this.date);
}

class FetchAstroCalendarDatesEvent extends AstroEvent {
  final String date;
  FetchAstroCalendarDatesEvent(this.date);
}
