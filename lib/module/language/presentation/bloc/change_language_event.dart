part of 'change_language_bloc.dart';

abstract interface class ChangeLanguageEvent {}

final class CheckIfAlreadySelectedLocaleExistsEvent extends ChangeLanguageEvent {}

final class OnLanguageSelectionEvent extends ChangeLanguageEvent {
  final String languageCode;

  OnLanguageSelectionEvent(this.languageCode);
}
