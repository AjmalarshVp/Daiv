import '../../../data/models/astro_panchang_model.dart';

abstract class AstroPanchangState {
}

class AstroPanchangLoadingState extends AstroPanchangState {}

class AstroPanchangLoadedState extends AstroPanchangState {
  final AstroPanchang panchang;

  AstroPanchangLoadedState({required this.panchang});
}

class AstroPanchangErrorState extends AstroPanchangState {
  final String message;

  AstroPanchangErrorState({required this.message});
}
