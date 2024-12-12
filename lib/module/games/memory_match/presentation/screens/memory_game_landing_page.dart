import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gif/gif.dart';
import 'package:go_router/go_router.dart';

import '../../../../../utils/constants/routes_name.dart';

class MemoryGameLandingPage extends StatefulWidget {
  const MemoryGameLandingPage({super.key});

  @override
  State<MemoryGameLandingPage> createState() => _MemoryGameLandingPageState();
}

class _MemoryGameLandingPageState extends State<MemoryGameLandingPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Memory Match',
      ),
      body: Stack(
        children: [
          Image.asset(
            AssetsPath.signUpCover,
            fit: BoxFit.cover,
            width: double.maxFinite,
            height: size.height,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Gif(
                    image: const AssetImage(
                      GifPath.memoryGameLPGif,
                    ),
                    fit: BoxFit.cover,
                    autostart: Autostart.loop,
                  ),
                  Text(
                    'Memory Match',
                    style: style.medium20?.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  20.hGap,
                  Text(
                    '"Sharpen your memory, win\n exciting awards!"',
                    style: style.medium14,
                    textAlign: TextAlign.center,
                  ),
                  10.hGap,
                  Row(
                    children: [
                      Expanded(
                        child: CommonElevatedButton(
                          label: 'Play now!',
                          labelTStyle: style.bold18?.copyWith(
                            color: Colors.white,
                          ),
                          onPressed: () {
                            context.push(Routes.memoryGameLevelScreen);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
