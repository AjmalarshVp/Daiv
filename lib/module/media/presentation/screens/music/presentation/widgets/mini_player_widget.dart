import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/module/authentication/presentation/screens/authentication_screen.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class MiniPlayerWidget extends StatefulWidget {
  const MiniPlayerWidget({super.key});

  @override
  State<MiniPlayerWidget> createState() => _MiniPlayerWidgetState();
}

class _MiniPlayerWidgetState extends State<MiniPlayerWidget> {

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Container(
      height: 80,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: Theme.of(context)
              .extension<CustomCardTheme>()!
              .outLineBorderGradient),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          9.wGap,
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              AssetsPath.domeImg,
              height: 70,
              width: 70,
              fit: BoxFit.fill,
            ),
          ),
          10.wGap,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(appLocalizations.shiva),
               Text(appLocalizations.subText),
            ],
          ),
          const Spacer(),
          CustomSvgIcons(icon: SvgIcons.backWardIcon),
          30.wGap,
          CircleAvatar(
              backgroundColor: Colors.white,
              radius: 22,
              child: CustomSvgIcons(
                icon: SvgIcons.playIcon,
              )),
          30.wGap,
          CustomSvgIcons(icon: SvgIcons.forwardIcon),
          40.wGap
        ],
      ),
    );
  }
}
