part of 'change_language_bloc.dart';

abstract class ChangeLanguageState {}

class ChangeLanguageInitialState extends ChangeLanguageState {}

class NewLanguageSelectedState extends ChangeLanguageState {
  final Locale locale;

  NewLanguageSelectedState(this.locale);
}

class LanguageErrorState extends ChangeLanguageState{
  final String error;

  LanguageErrorState(this.error);
}