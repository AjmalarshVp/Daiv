import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_button_theme.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData themeData = ThemeData(
  disabledColor: const Color(0xffAD8E8E),
  bottomAppBarTheme: const BottomAppBarTheme(
    color: Colors.transparent,
  ),
  fontFamily:
      // 'CabinetGrotesk',
      GoogleFonts.manrope().fontFamily,
  colorScheme: const ColorScheme.light(
    primary: Color(0xffC796AB),
    onPrimary: Colors.black,
    onSurface: Colors.black,
    outline: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFF000000),
  ),
  scaffoldBackgroundColor: const Color(0xff0D0C11),
  primaryColor: const Color(0xffEE9D48),
  shadowColor: const Color(0xFFFFD4D4),
  cardColor: const Color(0xffffffff),
  dialogBackgroundColor: const Color(0xffFFFFFF),
  primaryIconTheme: const IconThemeData(
    color: Color(0xff777777),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: Colors.white,
    ),
  ),
  dividerTheme: const DividerThemeData(
    color: Color(0xffACAEC3),
  ),
  buttonTheme: ButtonThemeData(
    colorScheme: const ColorScheme.light(),
// buttonColor: Color(0xff000000),
// hoverColor: Color(0xff222529),
// focusColor: Color(0xff000000),
// splashColor: Color(0xff38404b),
// highlightColor: Color(0xfffdf0d5),
// disabledColor: Color(0xffACAEC3),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12), // Adjust the radius
    ),
    disabledColor: const Color(0xff1a28b8),
    padding: const EdgeInsets.symmetric(
      horizontal: 20,
      vertical: 10,
    ),
  ),
).copyWith(
  extensions: <ThemeExtension<dynamic>>[
    CustomCardTheme(
      tabBarLinearGradient: const LinearGradient(colors: []),
      outLineBorderGradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xffCD9738).withOpacity(1.0),
          const Color(0xffFFEAAE).withOpacity(1.0),
          const Color(0xffF2CF66).withOpacity(1.0),
          const Color(0xffAE6F29).withOpacity(1.0),
        ],
// stops: const [0.100, 0.75, 0.39, 0.0],
      ),
      outLineDisableBorderGradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xffffffff).withOpacity(0.50),
          const Color(0xff1E1E1E).withOpacity(0.100),
          const Color(0xffffffff).withOpacity(0.60),
        ],
      ),
      gameCardGradient: LinearGradient(
        begin: const Alignment(-1.0, -0.2),
        end: const Alignment(1.0, 0.2),
        colors: [
          const Color(0xFFFFFFFF),
          const Color(0xff1E1E1E).withOpacity(0.0),
          const Color(0xFFFFFFFF),
        ],
        stops: const [0.40, 0.40, 100],
      ),
      successBoxGradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[
          const Color(0xff15FF00).withOpacity(0.5),
          const Color(0xff15FF00).withOpacity(0.0),
        ],
        stops: const [0, 100],
      ),
      cancelBoxGradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[
          const Color(0xffFF0000).withOpacity(0.5),
          const Color(0xffFF0000).withOpacity(0.0),
        ],
        stops: const [0, 100],
      ),
      productCardColor: Colors.black,
    ),
    CustomColors(
      greenColors: ColorPalette(),
      redColors: ColorPalette(),
      blackColor: ColorPalette(),
      grayColors: ColorPalette(secondColor: const Color(0xff67687C)),
      orangeColors: ColorPalette(
        primary: const Color(0xffCD9738),
        secondColor: const Color(0xffEE9D48),
      ),
    ),
    ButtonWithBorder(
      buttonStyle: CustomButtonStyle(
        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          color: Color(0xff000000),
          fontSize: 12,
        ),
        elevation: 0,
        shadowColor: Colors.transparent,
        onPrimary: Colors.transparent,
        disabledBackgroundColor: const Color(0xff46464F),
        backgroundColor: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
// const Color(0xffF3F1EB).withOpacity(0),
            const Color(0xffCD9738).withOpacity(0.21),
            const Color(0xffAE6F29).withOpacity(0.53),
            const Color(0xff5E3516).withOpacity(0.82),
          ],
        ),
      ),
    ),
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
        color: Color(0xFF000000),
      ),
      extraBold18: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: Color(0xFF000000),
      ),
      medium17: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        color: Color(0xFF000000),
      ),
      medium18: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        color: Color(0xFF000000),
      ),
      medium18Black: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: Color(0xFF000000),
      ),
      medium18Green: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: Color(0xFF47B881),
      ),
      medium18Red: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: Color(0xFFC23030),
      ),
      lightGrey10: const TextStyle(
        fontWeight: FontWeight.w200,
        color: Color(0xff8D8E9F),
        fontSize: 10,
      ),
      greyRegular10: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xff8D8E9F),
        fontSize: 10,
      ),
      regular10: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 10,
      ),
      bold10: const TextStyle(
        fontWeight: FontWeight.bold,
        color: Color(0xFF000000),
        fontSize: 10,
      ),
      boldGrey12: const TextStyle(
        fontWeight: FontWeight.bold,
        color: Color(0xFF000000),
        fontSize: 12,
      ),
      light15: const TextStyle(
        fontWeight: FontWeight.w200,
        color: Color(0xFF000000),
        fontSize: 15,
      ),
      light17: const TextStyle(
        fontWeight: FontWeight.w200,
        color: Color(0xFF000000),
        fontSize: 17,
      ),
      lightWhite14: const TextStyle(
        fontWeight: FontWeight.w200,
        color: Color(0xFF000000),
        fontSize: 14,
      ),
      regular9: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 9,
        overflow: TextOverflow.ellipsis,
      ),
      regular4: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 5,
        overflow: TextOverflow.ellipsis,
      ),
      regular11: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 11,
        overflow: TextOverflow.ellipsis,
      ),
      regular11Gray: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xff8D8E9F),
        fontSize: 11,
        overflow: TextOverflow.ellipsis,
      ),
      regular12: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 12,
        overflow: TextOverflow.ellipsis,
      ),
      regular13: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFFF7F7F7),
        fontSize: 13,
      ),
      regular15: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 15,
      ),
      regular17: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 17,
      ),
      regular18: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 18,
      ),
      regular19: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 19,
      ),
      regular20: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 20,
      ),
      regular24: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 24,
      ),
      regular27: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 27,
      ),
      regular28: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 28,
      ),
      regularGrey10: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 10,
      ),
      regularGrey11: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 11,
        color: Color(0xFF000000),
      ),
      regularGreyShade14: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 14,
        color: Color(0xFF000000),
      ),
      boldGrey14: const TextStyle(
        fontWeight: FontWeight.w700,
        color: Color(0xff8D8E9F),
        fontSize: 14,
      ),
      regularGrey16: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 16,
        color: Color(0xff8D8E9F),
      ),
      lightGrey14: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 14,
        color: Color(0xff8D8E9F),
      ),
      bold14: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 14,
        color: Color(0xFF000000),
      ),
      semiBold14: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: Color(0xFF000000),
      ),
      semiBold18: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: Color(0xFF000000),
      ),
      semiBold18Grey: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: Color(0xff8D8E9F),
      ),
      semiBold14Black: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: Color(0xFF000000),
      ),
      semiBold16: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 16,
        color: Color(0xFFFFFFFF),
      ),
      bold16: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 16,
        color: Color(0xFF000000),
      ),
      bold16lightGreen: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 16,
        color: Color(0xff428588),
      ),
      lineThrough14: const TextStyle(
        decoration: TextDecoration.lineThrough,
        letterSpacing: 0,
        color: Color(0xff8D8E9F),
        fontSize: 16,
      ),
      regularRed11: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 11,
        color: Color(0xffCC0033),
      ),
      regularRed12: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 12,
        color: Color(0xffCC0033),
      ),
      regularRed13: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 13,
        color: Color(0xffCC0033),
      ),
      regularWhite14: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFF000000),
        fontSize: 14,
      ),
      regularWhite12: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xFFFFFFFF),
        fontSize: 12,
      ),
      regularZambezi13: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 13,
        color: Color(0xff5A5959),
      ),
      regularZambezi14: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 14,
        color: Color(0xff5A5959),
      ),
      regularDarkGrey13: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 13,
        color: Color(0xff5A5959),
      ),
      regularDarkGrey15: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 15,
        color: Color(0xff5A5959),
      ),
      regularDarkGrey18: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 18,
        color: Color(0xff5A5959),
      ),
      regularDarkGrey20: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 20,
        color: Color(0xff5A5959),
      ),
      regularLightGrey15: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 15,
        color: Color(0xffC6C5C5),
      ),
      regularLightGrey16: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 16,
        color: Color(0xffC6C5C5),
      ),
      bold12: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: Color(0xFF000000),
      ),
      semiBold12: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xFF000000),
      ),
      semiBold12Green: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xff04CC9D),
      ),
      semiBold12Gray: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xffACAEC3),
      ),
      semiBold12GrayPrimary: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xff67687C),
      ),
      bold36: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 28,
        color: Color(0xFF000000),
      ),
      boldRed14: const TextStyle(
        fontWeight: FontWeight.w700,
        color: Color(0xFFFA4E4E),
        fontSize: 14,
      ),
      regularBrown16: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xff906457),
        fontSize: 16,
      ),
      regularBrown13: const TextStyle(
        fontWeight: FontWeight.w400,
        color: Color(0xff906457),
        fontSize: 13,
      ),
      avalonRegularWhite40: const TextStyle(
        color: Colors.white,
        fontSize: 40,
        fontWeight: FontWeight.w400,
        letterSpacing: 2,
      ),
      bold26: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 26,
        color: Color(0xFF000000),
      ),
      bold28PrimaryGreen: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 28,
        color: Color(0xff7EB4B1),
      ),
      regularRed20: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 20,
        color: Color(0xffEE6F6F),
      ),
      regularGrey20: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 20,
        color: Color(0xff787878),
      ),
      lineThrough10: const TextStyle(
        decoration: TextDecoration.lineThrough,
        letterSpacing: 0,
        color: Colors.grey,
        fontSize: 10,
      ),
      lightWhite10: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 10,
      ),
      lightWhite12: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 12,
        fontWeight: FontWeight.w300,
      ),
      medium14Black: const TextStyle(
        color: Color(0xFFFFFFFF),
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      medium14Grey: const TextStyle(
        color: Color(0xff8D8E9F),
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      medium15: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      light13: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 13,
        fontWeight: FontWeight.w300,
      ),
      light12: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 12,
        fontWeight: FontWeight.w300,
      ),
      medium13: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      medium14: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      lightBrown13: const TextStyle(
        color: Color(0xff906457),
        fontSize: 13,
        fontWeight: FontWeight.w300,
      ),
      lightBrown16: const TextStyle(
        color: Color(0xff906457),
        fontSize: 16,
        fontWeight: FontWeight.w300,
      ),
      mediumGrey11: const TextStyle(
        color: Color(0xff686767),
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
      medium13Grey: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: Color(0xffACAEC3),
      ),
      mediumGrey16: const TextStyle(
        color: Color(0xff686767),
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      regularWhite13: const TextStyle(
        color: Color(0xFFFFFFFF),
        fontSize: 13,
        fontWeight: FontWeight.w400,
      ),
      medium20: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      extraLight18: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 18,
        fontWeight: FontWeight.w300,
      ),
      bold18: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
      regularGrey12: const TextStyle(
        color: Color(0xff686767),
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      regularGrey14: const TextStyle(
        color: Color(0xff686767),
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      regular14: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      regular14Red: const TextStyle(
        color: Color(0xFFF64C4C),
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      regular14lightGrey: const TextStyle(
        color: Color(0xffACAEC3),
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      medium10: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 10,
        fontWeight: FontWeight.w500,
      ),
      medium5: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 5,
        fontWeight: FontWeight.w500,
      ),
      medium11: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
      medium12: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      medium16: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      medium16PrimaryColor: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color(0xff0BFDC6),
      ),
      semiBold18PrimaryColor: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: Color(0xff0BFDC6),
      ),
      extraMediumGrey12: const TextStyle(
        color: Color(0xff787878),
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      light14: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 14,
        fontWeight: FontWeight.w300,
      ),
      regular16: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      regular16GraySecondary: const TextStyle(
        color: Color(0xff8D8E9F),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      regular16Gray: const TextStyle(
        color: Color(0xff8D8E9F),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      regular16Red: const TextStyle(
        color: Color(0xffDC3E3E),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      regular16PrimaryColor: const TextStyle(
        color: Color(0xff0BFDC6),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      light12PrimaryColor: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w300,
        color: Color(0xff0BFDC6),
      ),
      medium17PrimaryColor: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        color: Color(0xff0BFDC6),
      ),
      medium30: const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w500,
        color: Color(0xFF000000),
      ),
      semiBold30PrimaryColor: const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        color: Color(0xff0BFDC6),
      ),
      semiBold30White: const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        color: Color(0xffF7F7F7),
      ),
      semiBold30Red: const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        color: Color(0xffF64C4C),
      ),
      semiBold24: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Color(0xffF7F7F7),
      ),
      bold24: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w900,
        color: Color(0xffF7F7F7),
      ),
      semiBold24PrimaryColor: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Color(0xff0BFDC6),
      ),
      semiBold26PrimaryColor: const TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        color: Color(0xff0BFDC6),
      ),
      semiBold14PrimaryColor: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Color(0xff0BFDC6),
      ),
      medium24PrimaryColor: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Color(0xff0BFDC6),
      ),
      regular24PrimaryColor: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w400,
        color: Color(0xff0BFDC6),
      ),
      regular20PrimaryColor: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        color: Color(0xff0BFDC6),
      ),
      semiBold14Red: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.red,
      ),
      regular17PrimaryColor: const TextStyle(
        fontSize: 17,
        color: Color(0xff0BFDC6),
      ),
      bold52PrimaryColor: const TextStyle(
        fontSize: 52,
        fontWeight: FontWeight.bold,
        color: Color(0xff0BFDC6),
      ),
      bold28PrimaryColor: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Color(0xff0BFDC6),
      ),
      semiBold20PrimaryColor: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Color(0xff0BFDC6),
      ),bold20: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
      color: Colors.white
      ),
      semiBold20BlackPrimary: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Color(0xff1D1D27),
      ),
      semiBold9: const TextStyle(
        fontSize: 9,
        fontWeight: FontWeight.w600,
        color: Color(0xFF000000),
      ),
      semiBold26: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 26,
        color: Color(0xFF020101),
      ),
      semiBold6: const TextStyle(
        fontSize: 6,
        fontWeight: FontWeight.w600,
        color: Color(0xFF000000),
      ),
      semiBold60PrimaryColor: const TextStyle(
        fontSize: 60,
        fontWeight: FontWeight.w600,
        color: Color(0xff0BFDC6),
      ),
      semiBold40PrimaryColor: const TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.w600,
        color: Color(0xff0BFDC6),
      ),
      bold22: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      regular18CadetBlue: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: Color(0xffACAEC3),
      ),
      regular13CadetBlue: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: Color(0xffACAEC3),
      ),
      regular18Red: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: Color(0xffF64C4C),
      ),
      medium11Red: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: Color(0xffF64C4C),
      ),
    ),
  ],
);
