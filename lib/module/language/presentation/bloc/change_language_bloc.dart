import 'dart:ui';

import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/language/domain/use_case.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'change_language_event.dart';
part 'change_language_state.dart';

class ChangeLanguageBloc
    extends Bloc<ChangeLanguageEvent, ChangeLanguageState> {
  final useCase = LanguageUseCase();

  ChangeLanguageBloc() : super(ChangeLanguageInitialState()) {
    on<OnLanguageSelectionEvent>(_changeLanguageEvent);
    on<CheckIfAlreadySelectedLocaleExistsEvent>(
        _checkIfAlreadySelectedLocaleExistsEvent);
  }

  void _checkIfAlreadySelectedLocaleExistsEvent(
      CheckIfAlreadySelectedLocaleExistsEvent event,
      Emitter<ChangeLanguageState> emit) async {
    final result = await useCase.checkIfThereAnyLocale();
    String locale = _removeLocaleModifier(result);
    return emit(NewLanguageSelectedState(Locale(locale)));
  }

  Future<void> _changeLanguageEvent(
      OnLanguageSelectionEvent event, Emitter<ChangeLanguageState> emit) async {
    await SecureStorage().write(
        key: SecureStorageEnum.selectedLocale.name, value: event.languageCode);
    String locale = _removeLocaleModifier(event.languageCode);
    print('locale $locale');
    return emit(NewLanguageSelectedState(Locale(locale)));
  }

  String _removeLocaleModifier(String locale) {
    return locale.split('_')[0];
  }
}
