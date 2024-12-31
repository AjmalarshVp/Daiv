import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class NumberCard extends StatelessWidget {
  const NumberCard({super.key, this.asset, this.desc, required this.index});
  final int index;
  final String? asset;
  final String? desc;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            asset ?? AssetsPath.tarotNumberCard,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 85.w,
            height: 100.h,
            child: TextWidget(
              textContent: desc ?? index.toString(),
              tStyle: (desc == null)
                  ? style.medium30!
                      .copyWith(color: Colors.black, fontSize: 64)!
                      .copyWith(
                        color: Colors.black,
                      )
                  : style.regular10!.copyWith(
                      color: Colors.black,
                    ),
              overFlow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
