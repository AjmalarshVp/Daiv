import '../data/models/astro_prediction_model.dart';

abstract class IAstroPredictionRepository {
  Future<AstroPrediction> fetchAstroPrediction(String zodiac, String date);
}
