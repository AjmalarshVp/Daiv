import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/authentication/presentation/screens/authentication_screen.dart';
import 'package:daiv/module/home_screen/presentation/widgets/banner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/module/home_screen/presentation/widgets/divine_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spinner_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../widgets/home_category_widgets.dart';
import '../widgets/product_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final appLocalizations = AppLocalizations.of(context)!;

    return CustomScaffold(
        appBar: AppBar(
          leadingWidth: 180,
          leading: Row(
            children: [
              10.wGap,
              const CircleAvatar(
                radius: 23,
                backgroundImage: AssetImage(AssetsPath.homeCate),
              ),
              10.wGap,
              Text(
                "Hi, Ashwika,",
                style: Theme.of(context)
                    .extension<TextStyleThemeExtension>()
                    ?.medium16!
                    .copyWith(
                      color: Colors.black,
                    ),
              )
            ],
          ),
        ),

        // CustomAppBar(
        //   title: "Hi, Ashwika",
        //   leading: false,
        //   centerTitle: false,
        //   isFavVisible: true,
        //
        //   backGroundColor: Colors.white,
        //    leadingExpand: true,
        //   leadingWidget: const Row(
        //     children: [
        //       SizedBox(width: 2,),
        // CircleAvatar(
        //   radius: 25,
        //   backgroundImage: AssetImage(AssetsPath.homeCate),
        // ),
        //     ],
        //   ),
        // ),
        body: Stack(
          children: [
            Container(
              height: size.height,
              width: size.width,
              decoration: const BoxDecoration(
                color: Colors.yellow,
                image: DecorationImage(
                    image: AssetImage(AssetsPath.bg), fit: BoxFit.fitHeight),
              ),
            ),
            const SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 85,
                  ),
                  HomeScreenBannerWidget(),
                  HomeCategoryWidgets(),
                  SpinnerWidget(),
                  HomeProductView(),
                  DivineWidget(),
                  CreateTempleWidget()
                ],
              ),
            ),
          ],
        ));
  }
}
