import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:google_fonts/google_fonts.dart';

final ThemeData theme = ThemeData(
  fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
  scaffoldBackgroundColor: const Color(0xff0D0C11),
  primaryColor: const Color(0xff0BFDC6),
  disabledColor: const Color(0xff46464F),
  dialogBackgroundColor: const Color(0xffFFFFFF),
  cardColor: const Color(0xff181822),
  shadowColor: const Color(0xFFFFD4D4),

  // Color Scheme
  colorScheme: const ColorScheme.light(
    primary: Color(0xffC796AB),
    onPrimary: Colors.white,
    onSurface: Colors.white,
    outline: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFFFFFFF),
  ),

  // Bottom App Bar
  bottomAppBarTheme: const BottomAppBarTheme(
    color: Color(0xffFFFFFF),
  ),

  // Icon Theme
  primaryIconTheme: const IconThemeData(
    color: Color(0xff777777),
  ),

  // Text Button Theme
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: Colors.white,
    ),
  ),

  // Custom Text Styles
  extensions: <ThemeExtension<dynamic>>[
    TextStyleThemeExtension(
      medium11Grey: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: Color(0xff8D8E9F),
      ),
      thin13: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w200,
        color: Color(0xFF000000),
      ),
      light13Grey: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w300,
        color: Color(0xff8D8E9F),
      ),
      regular12Grey: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Color(0xff8D8E9F),
      ),
      light16Grey: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w300,
        color: Color(0xff8D8E9F),
      ),
      medium16Grey: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color(0xff8D8E9F),
      ),
      thin18: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w200,
        color: Color(0xFFFFFFFF),
      ),
      extraBold18: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: Color(0xFFFFFFFF),
      ),
      medium17: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        color: Color(0xFFFFFFFF),
      ),
      medium18: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        color: Color(0xFFFFFFFF),
      ),
      boldGrey14: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 14,
        color: Color(0xff8D8E9F),
      ),
      bold14: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 14,
        color: Color(0xFFFFFFFF),
      ),
      regular12: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFFFFFFFF),
        fontSize: 12,
        overflow: TextOverflow.ellipsis,
      ),
      bold36: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 28,
        color: Color(0xFFFFFFFF),
      ),
      boldRed14: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 14,
        color: Color(0xFFFA4E4E),
      ),
      semiBold12Gray: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xffACAEC3),
      ),
      regularBrown16: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 16,
        color: Color(0xff906457),
      ),
    ),
  ],
);
