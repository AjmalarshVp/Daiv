import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class SpiritualServiceWidget extends StatelessWidget {
  const SpiritualServiceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;
    final style = theme.extension<TextStyleThemeExtension>()!;
    return Container(
      height: 282.h,
      margin: EdgeInsets.symmetric(vertical: 20.h, horizontal: 10.w),
      padding: EdgeInsets.only(top: 90.h, left: 5.w, right: 5.w, bottom: 20.h),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            AssetsPath.spiritualImage,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextWidget(
            textContent: '"${appLocalization.readyToBePillar}"',
            tStyle: style.bold18!,
          ),
          TextWidget(
            textContent: '"${appLocalization.bringTempleCloser}"',
            tStyle: style.medium10!,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CommonElevatedButton(
                onPressed: () async {
                  final Uri url = Uri.parse('https://admin.daiv.co.in/welcome');

                  if (!await launchUrl(url)) {
                    throw Exception('Could not launch $url');
                  }
                },
                shadow: true,
                label: appLocalization.registerNow,
                height: 45.h,
                width: 120.w,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
