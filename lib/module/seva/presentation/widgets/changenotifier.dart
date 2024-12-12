import 'package:daiv/common_import.dart';

class TextFieldStateNotifier extends ChangeNotifier {
  bool _isTextFieldActive = false;

  bool get isTextFieldActive => _isTextFieldActive;

  void setTextFieldActive(bool isActive) {
    _isTextFieldActive = isActive;
    notifyListeners();
  }
}
