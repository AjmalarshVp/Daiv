import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/reels/data/model/reels_model.dart';
import 'package:daiv/module/reels/domain/repositories/reel_repository_impl.dart';
import 'package:daiv/module/reels/presentation/bloc/reel_bloc.dart';
import 'package:daiv/module/reels/presentation/screens/widgets/reels_player.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'arguments/add_reel_screen_args.dart';

class ReelsLandingPage extends StatefulWidget {
  const ReelsLandingPage({super.key});

  @override
  State<ReelsLandingPage> createState() => _ReelsLandingPageState();
}

class _ReelsLandingPageState extends State<ReelsLandingPage> {
  final ReelBloc reelBloc = ReelBloc(reelApi: ReelApiImpl())..add(GetReels());
  late VideoPlayerController playerController;
  bool isLoading = false;
  ReelsModel? response;
  List<Map<int, bool>> favDatas = [];
  List<FavData> favData = [];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      backgroundColor: Colors.black,
      extendBody: false,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            10.wGap,
            Text(
              appLocalization.clips,
              style: style.bold16?.copyWith(
                color: Colors.white,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                if (playerController.value.isPlaying) {
                  playerController.pause();
                }
                context.push(
                  Routes.addReelScreen,
                  extra: AddReelScreenArgs(reelBlocCtx: context),
                );
              },
              child: const Icon(
                Icons.camera_alt_outlined,
                color: Colors.white,
                size: 25,
              ),
            ),
          ],
        ),
      ),
      body: BlocProvider(
        create: (_) => reelBloc,
        child: BlocConsumer<ReelBloc, ReelState>(
          listener: (context, state) {
            if (state is ReelsLoadingState) {
              isLoading = true;
            }
            if (state is Reels) {
              response = state.data;
              isLoading = false;

              // Creating a list of FavData objects

              for (int idx = 0; idx < response!.content.length; idx++) {
                final reel = response!.content[idx];
                final likeCount = reel.reels.likeCount;
                final isLiked = reel.userReelInteraction.liked;

                // Ensure the list has enough entries
                while (favData.length <= idx) {
                  favData.add(FavData(
                      isLiked: false, reelsCount: 0)); // Add a default entry
                }

                // Update the favData list with new FavData at the current index
                favData[idx] = FavData(isLiked: isLiked, reelsCount: likeCount);
              }

              print(
                  "Updated Fav Data: ${favData[0].isLiked},${favData[0].reelsCount}");
            }
          },
          builder: (context, state) {
            if (!isLoading && response != null) {
              return PageView.builder(
                  itemCount: 5,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (ctx, idx) {
                    return ReelsPlayer(
                      index: idx,
                      reelContent: response!.content[idx],
                      player: (VideoPlayerController controller) {
                        playerController = controller;
                      },
                      onLike: (int id, bool isLiked, int count) {
                        context.read<ReelBloc>().add(
                              InteractWithReelEvent(
                                reelId: id,
                                isLiked: !response!
                                    .content[idx].userReelInteraction.liked,
                              ),
                            );
                        if (isLiked) {
                          favData[idx] =
                              FavData(isLiked: true, reelsCount: count);
                        } else {
                          favData[idx] =
                              FavData(isLiked: false, reelsCount: count);
                        }
                      },
                      favData: favDatas,
                      isLiked: favData[idx].isLiked,
                      reelsCount: favData[idx].reelsCount,
                    );
                  });
            } else {
              return Container(
                color: Colors.black,
              );
            }
          },
        ),
      ),
    );
  }
}

class FavData {
  bool isLiked;
  int reelsCount;

  // Constructor to initialize the values
  FavData({
    required this.isLiked,
    required this.reelsCount,
  });

  // A method to convert the object to a map
  Map<String, dynamic> toMap() {
    return {
      'isLiked': isLiked,
      'reelsCount': reelsCount,
    };
  }

  // A method to create an object from a map
  factory FavData.fromMap(Map<String, dynamic> map) {
    return FavData(
      isLiked: map['isLiked'] ?? false,
      reelsCount: map['reelsCount'] ?? 0,
    );
  }
}
