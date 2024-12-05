import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/media/presentation/widgets/catogary_button.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class VideoLandingPage extends StatefulWidget {
  const VideoLandingPage({super.key});

  @override
  State<VideoLandingPage> createState() => _VideoLandingPageState();
}

class _VideoLandingPageState extends State<VideoLandingPage> {
  final ValueNotifier<String> selectedIndex = ValueNotifier<String>('');
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Video',
        action: [
          CustomSvgIcons(
            icon: SvgIcons.searchIcon,
          ),
          25.wGap,
          CustomSvgIcons(
            icon: SvgIcons.notificationIcon,
          ),
          15.wGap,
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              Row(
                children: [
                  CategoryButton(
                    onPressed: () {},
                    buttonIcon: AssetsPath.aarti,
                    buttonName: 'Aarti',
                    isSelected: false,
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
