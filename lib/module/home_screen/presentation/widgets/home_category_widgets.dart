import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/product_and_category_screen_args.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeCategoryWidgets extends StatelessWidget {
  HomeCategoryWidgets({super.key});


  final List<String> image = [
    AssetsPath.homeGameIcon,
    AssetsPath.homeBookPrasadam,
    AssetsPath.homePoojaIcon,
    AssetsPath.homeBookPurohit,
  ];
  final List<String> routes = [
    Routes.gameLandingPage,
    Routes.allExploreTempleScreen,
    Routes.storeLandingScreen,
    Routes.storeLandingScreen,
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;
    final List<String> category = [
      appLocalization.funZone,
      appLocalization.bookPrasadam,
      // "Puja Essentials",
      // "Book Purohit",
    ];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: BlocProvider(
        create: (context) =>
            SevaBloc(SevaRepositoryImpl())..add(GetAllExploreTempleEvent()),
        child: BlocBuilder<SevaBloc, SevaState>(
          builder: (context, state) {
            return SizedBox(
              height: size.height * 0.10,
              child: GridView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 6,
                  mainAxisSpacing: 8,
                  childAspectRatio: 2.3,
                ),
                itemCount: category.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      if (routes[index] == Routes.allExploreTempleScreen) {
                        if (state is ExploreTempleDataFetchedState) {
                          context.push(Routes.allExploreTempleScreen,
                              extra: state.templeExplores);
                        }
                      } else {
                        context.push(routes[index],
                            extra: (routes[index] ==
                                    Routes.productsAndCategoryScreen)
                                ? ProductsCategoryScreenArgs(context: context)
                                : null);
                      }
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            top: BorderSide.none,
                            left: BorderSide(color: Colors.grey, width: 0.5),
                            bottom: BorderSide(color: Colors.grey, width: 0.1),
                          ),
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Image.asset(
                              image[index],
                              width: 60,
                              height: 51,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: SizedBox(
                                height: 52.h,
                                width: 80,
                                child: Text(
                                  category[index],
                                  textAlign: TextAlign.start,
                                  style: theme
                                      .extension<TextStyleThemeExtension>()
                                      ?.medium14!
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
          },
        ),
      ),
    );
  }
}
