import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/constants/assets_path.dart';

class HomeCategoryWidgets extends StatelessWidget {
  const HomeCategoryWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: size.height * 0.22,
        child: GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 1.0,
            mainAxisSpacing: 1.0,
            childAspectRatio: 2.1,
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.white,
              child: Container(
                // height: 30,
                width: size.width / 3,
                decoration: const BoxDecoration(
                    border: Border(
                      top:  BorderSide.none,
                      // BorderSide(
                      //     color: Colors.grey, width: 0.5),

                      left: BorderSide(
                          color: Colors.grey, width: 0.5),
                      // White border on left
                      bottom:
                      BorderSide(
                          color: Colors.grey, width: 0.5), // No border on bottom
                    ),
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
      ),
    );
  }
}
