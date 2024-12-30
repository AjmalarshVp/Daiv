abstract class AstroPredictionEvent {}

class FetchAstroPrediction extends AstroPredictionEvent {
  final String zodiac;
  final String date;

  FetchAstroPrediction({required this.zodiac, required this.date});
}
