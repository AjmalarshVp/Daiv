import 'package:daiv/common_import.dart';
import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:go_router/go_router.dart';

class HomeCategoryWidgets extends StatelessWidget {
  HomeCategoryWidgets({super.key});

  final List<String> category = [
    "Puja Essentials",
    "Book Prasadam",
    "Book Purohit",
    "Anand Kshetra"
  ];
  final List<String> image = [
    "https://m.media-amazon.com/images/I/81-D183LI5L._AC_UF894,1000_QL80_.jpg",
    "https://cycle.in/cdn/shop/files/SampoornaDurgaPoojaKit01.jpg?v=1724394136&width=640",
    "https://m.media-amazon.com/images/I/81-D183LI5L._AC_UF894,1000_QL80_.jpg",
    "https://cycle.in/cdn/shop/files/SampoornaDurgaPoojaKit01.jpg?v=1724394136&width=640"
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: size.height * 0.21,
        child: GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 6,
            mainAxisSpacing: 8,
            childAspectRatio: 2.3,
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: (){
                context.push(Routes.gameLandingPage);
              },
              child: Container(
                decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      top: BorderSide.none,
                      // BorderSide(
                      //     color: Colors.grey, width: 0.5),

                      left: BorderSide(color: Colors.grey, width: 0.5),
                      // White border on left
                      bottom: BorderSide(
                          color: Colors.grey, width: 0.1), // No border on bottom
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Image.network(
                        image[index],
                        width: 50,
                        height: 46,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: SizedBox(
                          height: 40,
                          width: 80,
                          child: Text(
                            category[index],
                            textAlign: TextAlign.start,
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
