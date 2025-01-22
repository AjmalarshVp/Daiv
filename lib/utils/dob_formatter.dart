import 'package:flutter/services.dart';

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // Prevent invalid input (non-digit or length > 10)
    final newText = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (newText.length > 8) {
      return oldValue;
    }

    String formattedText = '';
    if (newText.length <= 2) {
      formattedText = newText;
    } else if (newText.length <= 4) {
      formattedText = '${newText.substring(0, 2)}/${newText.substring(2)}';
    } else if (newText.length <= 8) {
      formattedText =
          '${newText.substring(0, 2)}/${newText.substring(2, 4)}/${newText.substring(4)}';
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
