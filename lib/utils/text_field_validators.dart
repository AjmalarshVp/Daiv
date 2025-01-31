import 'package:daiv/common_import.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';

class TextFieldValidators {
  TextFieldValidators({required this.context});

  final BuildContext context;

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppLocalizations.of(context)!.enterValidName;
    }
    return null;
  }

  String? validateBio(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppLocalizations.of(context)!.enterValidBio;
    }
    return null;
  }

  String? validateDob(String? value) {
    if (value == null || !_isValidDate(value)) {
      return 'Enter valid Date of Birth';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppLocalizations.of(context)!.enterValidEmail;
    }
    if (!RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b')
        .hasMatch(value)) {
      return AppLocalizations.of(context)!.enterValidEmail;
    }
    return null;
  }

  String? validateMobile(String value) {
    String reg = r'(^(?:[+0]9)?[0-9]{10,12}$)';
    RegExp regExp = RegExp(reg);
    if (value.length != 10) {
      return AppLocalizations.of(context)!.enterPhoneNumber;
    } else if (!regExp.hasMatch(value)) {
      return AppLocalizations.of(context)!.enterPhoneNumber;
    }
    return null;
  }

  String? validPinCode(String? value) {
    if (value?.isEmpty ?? false) {
      return AppLocalizations.of(context)!.enterValidPincode;
    } else if (!RegExp(r"^[1-9]\d{5}$").hasMatch(value ?? '')) {
      return AppLocalizations.of(context)!.enterValidPincode;
    }
    return null;
  }

  bool _isValidDate(String date) {
    try {
      DateFormat format = DateFormat("dd/MM/yyyy");
      format.parseStrict(date);
      return true;
    } catch (e) {
      return false;
    }
  }
}

extension on AppLocalizations {
  String? get enterValidBio => 'Please enter valid bio';
}
