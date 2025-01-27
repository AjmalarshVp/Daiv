import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../domain/astro_repository_impl.dart';
import 'astro_event.dart';
import 'astro_state.dart';

class AstroBloc extends Bloc<AstroEvent, AstroState> {
  final AstroRepositoryImpl astroRepository;
  List<DateTime> _markedDays = [];

  AstroBloc({required this.astroRepository}) : super(AstroLoadingState()) {
    on<FetchAstroPanchangEvent>(_onFetchAstroPanchang);
    on<FetchAstroPredictionEvent>(_onFetchAstroPrediction);
    on<FetchAstroCalendarEvent>(_onFetchAstroCalendar);
    on<FetchAstroCalendarDatesEvent>(_onFetchAstroCalendarDates);
  }

  Future<void> _onFetchAstroPanchang(
    FetchAstroPanchangEvent event,
    Emitter<AstroState> emit,
  ) async {
    emit(AstroPanchangLoadingState());
    try {
      final panchang = await astroRepository.fetchAstroPanchang(event.date);
      emit(AstroPanchangLoadedState(panchang: panchang));
    } catch (e) {
      emit(AstroPanchangErrorState(message: e.toString()));
    }
  }

  Future<void> _onFetchAstroPrediction(
    FetchAstroPredictionEvent event,
    Emitter<AstroState> emit,
  ) async {
    print('Event Received: $event');
    emit(AstroLoadingState()); // This will emit loading state initially
    try {
      final prediction = await astroRepository.fetchAstroPrediction(
        event.zodiac,
        event.date,
      );
      print('Prediction Fetched: $prediction');
      emit(AstroPredictionLoadedState(
          prediction)); // Emitting loaded state when data is fetched
    } catch (e) {
      print('Error: $e');
      emit(AstroErrorState(
          message:
              e.toString())); // Emitting error state if something goes wrong
    }
  }

  Future<void> _onFetchAstroCalendar(
    FetchAstroCalendarEvent event,
    Emitter<AstroState> emit,

  ) async {
    emit(AstroLoadingState());
    try {
      final calendar = await astroRepository.fetchAstroCalendar(event.date);

      final DateFormat dateFormat = DateFormat('yyyy-MM-dd');
      final markedDates = calendar.content
          .map((item) => DateTime.parse(item.date))
          .map((date) => dateFormat.format(date))
          .toList();
      emit(AstroCalendarLoadedState(calendar: calendar, markedDates: _markedDays));
    } catch (e) {
      emit(AstroErrorState(message: e.toString()));
    }
  }



  Future<void> _onFetchAstroCalendarDates(
      FetchAstroCalendarDatesEvent event,
      Emitter<AstroState> emit,
      ) async {
    print('Fetching Calendar Dates for date: ${event.date}');
    emit(AstroLoadingState());
    try {
      final calendar = await astroRepository.fetchAstroCalendarDates(event.date);
      print('Calendar Dates Fetched: $calendar');

      final DateFormat dateFormat = DateFormat('yyyy-MM-dd');
      final markedDates = calendar.content
          .map((item) => DateTime.parse(item.date))
          .map((date) => dateFormat.format(date))
          .toList();
      print('Marked Dates: $markedDates');
      emit(AstroCalendarDatesLoadedState(calendar: calendar, markedDates: _markedDays));
    } catch (e) {
      print('Error fetching Calendar Dates: $e');
      emit(AstroErrorState(message: e.toString()));
    }
  }









}
