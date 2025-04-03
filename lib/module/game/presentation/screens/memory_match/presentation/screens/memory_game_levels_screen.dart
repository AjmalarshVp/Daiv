import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/domain/memory_game_repo_impl.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/presentation/arguments/memory_game_argu.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/presentation/bloc/memory_game_bloc.dart';
import 'package:daiv/module/game/presentation/widgets/level_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class MemoryGameLevelsScreen extends StatefulWidget {
  const MemoryGameLevelsScreen({super.key});

  @override
  State<MemoryGameLevelsScreen> createState() => _MemoryGameLevelsScreenState();
}

class _MemoryGameLevelsScreenState extends State<MemoryGameLevelsScreen> {
  late MemoryGameBloc _bloc;

  @override
  void initState() {
    _bloc = MemoryGameBloc(MemoryGameRepoImpl())..add(GetMemoryGameEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: appLocalization.memoryMatch,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white
          // image: DecorationImage(
          //   image: AssetImage(
          //     AssetsPath.signUpCover,
          //   ),
          //   fit: BoxFit.cover,
          // ),
        ),
        child: BlocProvider(
          create: (context) => _bloc,
          child: Column(
            children: [
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      30.hGap,
                      Text(
                        appLocalization.levels,
                        style: style.bold18,
                      ),
                      60.hGap,
                      BlocBuilder<MemoryGameBloc, MemoryGameState>(
                        builder: (context, state) {
                          if (state is MemoryGameStartState) {
                            if (state.allImage.isEmpty) {
                              return const SizedBox.shrink();
                            }
                            return Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List.generate(
                                state.allImage.length,
                                (index) => LevelWidget(
                                  isDisabled: state.allImage[index].completed,
                                  theme: theme,
                                  style: style,
                                  level: state.allImage[index].sequenceLevel
                                      .toString(),
                                  isLocked: state.allImage[index].locked,
                                  images: state.allImage[index].allImages,
                                  id: state.allImage[index].id,
                                  nextId: (index < state.allImage.length - 1)
                                      ? state.allImage[index + 1].id
                                      : null,
                                  onTap: () {
                                    if (!state.allImage[index].locked &&
                                        !state.allImage[index].completed) {
                                      context
                                          .push(
                                        Routes.memoryGameScreen,
                                        extra: MemoryGameArgument(
                                          image:
                                              state.allImage[index].allImages,
                                          id: state.allImage[index].id,
                                          nextId: (index <
                                                  state.allImage.length - 1)
                                              ? state.allImage[index + 1]
                                                  .sequenceLevel
                                              : null,
                                          currentLevel: state
                                              .allImage[index].sequenceLevel,
                                          allLevels: state.allImage,
                                          context: context,
                                        ),
                                      )
                                          .whenComplete(() {
                                        _bloc.add(GetMemoryGameEvent());
                                      });
                                    }
                                  },
                                ),
                              ),
                            );
                          } else {
                            return const CircularProgressIndicator();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
