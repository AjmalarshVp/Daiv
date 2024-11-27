import 'package:daiv/common_import.dart';
import 'package:daiv/module/home_screen/presentation/widgets/banner_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/module/home_screen/presentation/widgets/divine_widget.dart';
import 'package:daiv/module/home_screen/presentation/widgets/spinner_widget.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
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
          centerTitle: true,
        ),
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
