import 'dart:math';

import 'package:equatable/equatable.dart';

import '../../data/models/astro_event_calender_model.dart';
import '../../data/models/astro_panchang_model.dart';
import '../../data/models/astro_prediction_model.dart';

abstract class AstroState extends Equatable {
  @override
  List<Object> get props => [];
}

class AstroLoadingState extends AstroState {}

class AstroPanchangLoadingState extends AstroState {}

class AstroPanchangLoadedState extends AstroState {
  final AstroPanchang panchang;
  AstroPanchangLoadedState({required this.panchang});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class AstroPanchangErrorState extends AstroState {
  final String message;

  AstroPanchangErrorState({required this.message});
}

class AstroPredictionLoadedState extends AstroState {
  final AstroPrediction prediction;

  AstroPredictionLoadedState(this.prediction);
}

class AstroCalendarLoadedState extends AstroState {
  final AstroCalendar calendar;
  final List<DateTime> markedDates;

  AstroCalendarLoadedState({required this.calendar, required this.markedDates});
}

class AstroCalendarDatesLoadedState extends AstroState {
  final AstroCalendar calendar;
  final List<DateTime> markedDates;

  AstroCalendarDatesLoadedState(
      {required this.calendar, required this.markedDates});
}

class AstroErrorState extends AstroState {
  final String message;

  AstroErrorState({required this.message});
}
class CalenderLoadingState extends AstroState {}