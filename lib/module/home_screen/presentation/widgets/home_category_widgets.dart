import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart';
import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/product_and_category_screen_args.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/product_and_category_screen_args.dart';
import 'package:daiv/utils/constants/assets_path.dart';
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
    AssetsPath.homePoojaIcon,
    AssetsPath.homeBookPrasadam,
    AssetsPath.homeBookPurohit,
    AssetsPath.homeGameIcon,
  ];
  final List<String> routes = [
    Routes.productsAndCategoryScreen,
    Routes.prasadListScreen,
    Routes.pujariLandingScreen,
    Routes.gameLandingPage
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: BlocProvider(
        create: (BuildContext context) =>
            CartBloc(cartApi: CartApiImpl())..add(GetCart()),
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            return SizedBox(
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
                    onTap: () {
                      context.push(routes[index],
                          extra: (routes[index] ==
                                  Routes.productsAndCategoryScreen)
                              ? ProductsCategoryScreenArgs(context: context)
                              : null);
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
                                height: 48.h,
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
