import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/i_astro_prediction_repository.dart';
import 'astro_prediction_event.dart';
import 'astro_prediction_state.dart';

class AstroPredictionBloc extends Bloc<AstroPredictionEvent, AstroPredictionState> {
  final IAstroPredictionRepository repository;

  AstroPredictionBloc(this.repository) : super(AstroPredictionLoadingState()) {
    on<FetchAstroPrediction>(_onFetchAstroPrediction);
  }

  Future<void> _onFetchAstroPrediction(
      FetchAstroPrediction event, Emitter<AstroPredictionState> emit) async {
    emit(AstroPredictionLoadingState());
    try {
      final prediction = await repository.fetchAstroPrediction(event.zodiac, event.date);
      emit(AstroPredictionLoadedState(prediction));
    } catch (e) {
      emit(AstroPredictionErrorState(e.toString()));
    }
  }
}
