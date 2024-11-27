import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/constants/assets_path.dart';

class DivineWidget extends StatefulWidget {
  const DivineWidget({super.key});

  @override
  State<DivineWidget> createState() => _DivineWidgetState();
}

class _DivineWidgetState extends State<DivineWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return Container(
      color: Colors.transparent,
      height: 200,
      child: Stack(
        children: [
          Positioned(
            right: 0,
            child: Container(
              height: 200,
              width: 200,
              decoration: const BoxDecoration(
                  // color: Colors.red,
                  image: DecorationImage(
                      image: AssetImage(AssetsPath.divine),
                      fit: BoxFit.contain)),
            ),
          ),
          Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Spin and try your luck",
                    style: theme.extension<TextStyleThemeExtension>()?.medium20,
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
