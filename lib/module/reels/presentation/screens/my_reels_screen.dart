import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
import 'package:daiv/module/reels/presentation/screens/reels_landing_page.dart';
import 'package:daiv/module/reels/presentation/screens/widgets/my_reels_player.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'arguments/my_reels_screen_args.dart';

class MyReelsScreen extends StatefulWidget {
  const MyReelsScreen({super.key, required this.args});

  final MyReelsScreenArgs args;

  @override
  State<MyReelsScreen> createState() => _MyReelsScreenState();
}

List<FavData> favData = [];

class _MyReelsScreenState extends State<MyReelsScreen> {
  final ReelBloc reelBloc = ReelBloc(reelApi: ReelApiImpl())..add(GetMyReels());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: appLocalization.clips,
        titleStyle: style.bold18?.copyWith(
          color: Colors.white,
        ),
        leadingWidget: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: const Icon(
            CupertinoIcons.back,
            size: 25,
            color: Colors.white,
          ),
        ),
        statusBarIconBrightness: Brightness.light, // For Android (dark icons)
      ),
      backgroundColor: Colors.black,
      body: BlocProvider(
        create: (_) => reelBloc,
        child: BlocBuilder<ReelBloc, ReelState>(builder: (context, state) {
          if (state is MyReels) {
            int initialPage = 0;

            if (state.data.content.isNotEmpty) {
              initialPage = state.data.content
                  .indexWhere((c) => c.id == widget.args.reelId);

              for (int idx = 0; idx < state.data.content.length; idx++) {
                final reel = state.data.content[idx];
                final likeCount = reel.likeCount;
                final isLiked = reel.isLiked;

                while (favData.length <= idx) {
                  favData.add(FavData(
                      isLiked: false, reelsCount: 0)); // Add a default entry
                }
                favData[idx] = FavData(isLiked: isLiked, reelsCount: likeCount);
              }
            }

            return PageView.builder(
              itemCount: state.data.content.length,
              controller: PageController(initialPage: initialPage),
              scrollDirection: Axis.vertical,
              itemBuilder: (ctx, idx) {
                return MyReelsPlayer(
                  reelContent: state.data.content[idx],
                  isLiked: favData[idx].isLiked,
                  likedCount: favData[idx].reelsCount,
                  onLike: (int id, bool isLiked, int count) {
                    if (isLiked) {
                      favData[idx] = FavData(isLiked: true, reelsCount: count);
                    } else {
                      favData[idx] = FavData(isLiked: false, reelsCount: count);
                    }
                  },
                );
              },
            );
          } else {
            return Container(
              color: Colors.black,
            );
          }
        }),
      ),
    );
  }
}
