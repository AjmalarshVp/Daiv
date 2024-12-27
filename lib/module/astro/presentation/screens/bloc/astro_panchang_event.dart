abstract class AstroPanchangEvent {}

class FetchAstroPanchangEvent extends AstroPanchangEvent {
  final String date;

  FetchAstroPanchangEvent(this.date);
}
