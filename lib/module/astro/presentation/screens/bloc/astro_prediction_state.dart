import '../../../data/models/astro_prediction_model.dart';

abstract class AstroPredictionState {}

class AstroPredictionLoadingState extends AstroPredictionState {}

class AstroPredictionLoadedState extends AstroPredictionState {
  final AstroPrediction prediction;

  AstroPredictionLoadedState(this.prediction);
}

class AstroPredictionErrorState extends AstroPredictionState {
  final String message;

  AstroPredictionErrorState(this.message);
}
