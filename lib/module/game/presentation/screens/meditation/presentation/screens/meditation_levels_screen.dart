import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/module/game/presentation/screens/meditation/domain/meditation_repo_impl.dart';
import 'package:daiv/module/game/presentation/screens/meditation/presentation/argument/meditation_argument.dart';
import 'package:daiv/module/game/presentation/screens/meditation/presentation/bloc/meditation_bloc.dart';
import 'package:daiv/module/game/presentation/widgets/level_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:daiv/utils/extensions/string_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MeditationLevelScreen extends StatefulWidget {
  const MeditationLevelScreen({super.key});

  @override
  State<MeditationLevelScreen> createState() => _MeditationLevelScreenState();
}

class _MeditationLevelScreenState extends State<MeditationLevelScreen> {
  late MeditationBloc _bloc;

  @override
  void initState() {
    _bloc = MeditationBloc(MeditationRepoImpl())..add(GetMeditationLevel());
    super.initState();
  }

  int currentLevel = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: appLocalization.mindfulArcade,
      ),
      body: Container(
        width: MediaQuery.sizeOf(context).width,
        decoration: const BoxDecoration(
          color: Colors.white
          // image: DecorationImage(
          //   image: AssetImage(AssetsPath.signUpCover),
          //   fit: BoxFit.fill,
          // ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              60.hGap,
              Text(
                appLocalization.levels,
                style:
                    style.semiBold30PrimaryColor!.copyWith(color: Colors.black),
              ),
              60.hGap,
              BlocProvider(
                create: (context) => _bloc,
                child: BlocConsumer<MeditationBloc, MeditationState>(
                  listener: (context, state) {
                    if (state is ShowLevelState) {
                      if (state.data.currentLevel != 0) {
                        currentLevel = state.data.currentLevel;
                      }
                    }
                  },
                  builder: (context, state) {
                    if (state is ShowLevelState) {
                      return Expanded(
                        child: SingleChildScrollView(
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: List.generate(
                              state.data.meditations.length,
                              (index) => LevelWidget(
                                theme: theme,
                                style: style,
                                level: state.data.meditations[index].level
                                    .toString(),
                                isLocked: (state.data.currentLevel + 1 >=
                                        state.data.meditations[index].level)
                                    ? false
                                    : true,
                                images: [],
                                isDisabled: index < currentLevel,
                                id: index,
                                nextId: index,
                                onTap: () async {
                                  if ((currentLevel + 1 ==
                                      state.data.meditations[index].level)) {
                                    final SecureStorage storage =
                                        SecureStorage();
                                    await storage
                                        .read(
                                            key: SecureStorageEnum
                                                .meditationShowCase.name)
                                        .toBool()
                                        .then((onValue) {
                                      if (!onValue) {
                                        storage.write(
                                            key: SecureStorageEnum
                                                .meditationShowCase.name,
                                            value: 'true');
                                      }
                                      if (context.mounted) {
                                        context
                                            .push(
                                          Routes.showCaseMeditationScreen,
                                          extra: MeditationArgument(
                                            isCaseShown: !onValue,
                                            modelData:
                                                state.data.meditations[index],
                                            nextId: state.data
                                                .meditations[index + 1].level,
                                          ),
                                        )
                                            .whenComplete(() {
                                          _bloc.add(GetMeditationLevel());
                                        });
                                      }
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                      );
                    } else {
                      return const CircularProgressIndicator();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
