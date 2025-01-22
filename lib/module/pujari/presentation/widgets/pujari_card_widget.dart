import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class PujariCardWidget extends StatelessWidget {
  const PujariCardWidget(
      {super.key,
      required this.assets,
      required this.buttonName,
      required this.onTap,
      required this.onButtonTap});
  final Function onTap;
  final Function onButtonTap;
  final String assets;
  final String buttonName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return GestureDetector(
      onTap: () => onTap.call(),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xffffffff).withOpacity(0.50),
              const Color(0xff1E1E1E).withOpacity(0.100),
              const Color(0xffffffff).withOpacity(0.60),
            ],
          ),
        ),
        child: Container(
          width: 162.w,
          margin: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(13),
            image: DecorationImage(
              image: NetworkImage(assets),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end, // Distribute space
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0), // Button padding
                child: ElevatedButton(
                  onPressed: () => onButtonTap.call(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 34, // Drop shadow
                    shadowColor: Colors.black.withOpacity(0.5),
                  ),
                  child: Text(
                    buttonName,
                    style: style.semiBold12!,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
