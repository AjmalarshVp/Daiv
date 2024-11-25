
import 'package:daiv/common_import.dart';

class SizeUtil {
  static late MediaQueryData _mediaQueryData;

  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
  }

  static MediaQueryData get mediaQuery => _mediaQueryData;
  static int get baseHeight => 812;
  static int get baseWidth => 375;
}
