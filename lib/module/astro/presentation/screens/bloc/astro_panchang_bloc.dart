import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/i_astro_panchang_repository.dart';
import 'astro_panchang_event.dart';
import 'astro_panchang_state.dart';

class AstroPanchangBloc extends Bloc<AstroPanchangEvent, AstroPanchangState> {
  final IAstroPanchangRepository repository;

  AstroPanchangBloc(this.repository) : super(AstroPanchangLoadingState()) {
    on<FetchAstroPanchangEvent>(_onFetchAstroPanchang);
  }

  Future<void> _onFetchAstroPanchang(
      FetchAstroPanchangEvent event, Emitter<AstroPanchangState> emit) async {
    emit(AstroPanchangLoadingState());
    try {
      final panchang = await repository.fetchAstroPanchang(event.date);
      emit(AstroPanchangLoadedState(panchang: panchang));
    } catch (e) {
      emit(AstroPanchangErrorState(message: e.toString()));
    }
  }
}
