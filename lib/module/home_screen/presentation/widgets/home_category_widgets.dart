import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/constants/assets_path.dart';

class HomeCategoryWidgets extends StatelessWidget {
  const HomeCategoryWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);

    return SizedBox(
      height: size.height * 0.29,
      child: GridView.builder(
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
          childAspectRatio: 1.7,
        ),
        itemCount: 4,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.white,
            child: Container(
              height: 40,
              width: size.width / 3,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10))),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Image.asset(AssetsPath.homeCate),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: SizedBox(
                        height: 40,
                        width: 80,
                        child: Text(
                          "Puja Essentials",
                          style: theme
                              .extension<TextStyleThemeExtension>()
                              ?.medium16!
                              .copyWith(color: Colors.black),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
