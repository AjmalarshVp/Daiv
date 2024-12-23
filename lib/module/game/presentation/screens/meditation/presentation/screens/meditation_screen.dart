import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/game/presentation/screens/meditation/domain/meditation_repo_impl.dart';
import 'package:daiv/module/game/presentation/screens/meditation/model/meditation_level_model.dart';
import 'package:daiv/module/game/presentation/screens/meditation/presentation/argument/meditation_argument.dart';
import 'package:daiv/module/game/presentation/screens/meditation/presentation/bloc/meditation_bloc.dart';
import 'package:daiv/utils/audio_common_service.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_lottie_animation.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:showcaseview/showcaseview.dart';

class ShowCaseMeditationScreen extends StatelessWidget {
  const ShowCaseMeditationScreen({super.key, required this.argument});
  final MeditationArgument argument;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ShowCaseWidget(
        enableShowcase: argument.isCaseShown,
        builder: (context) => MeditationScreen(meditation: argument.modelData),
      ),
    );
  }
}

class MeditationScreen extends StatefulWidget {
  const MeditationScreen({super.key, required this.meditation});
  final Meditation meditation;

  @override
  State<MeditationScreen> createState() => _MeditationScreenState();
}

class _MeditationScreenState extends State<MeditationScreen> {
  final AudioPlayerService _player = AudioPlayerService();
  late MeditationBloc _meditationBloc;
  String formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(d.inMinutes.remainder(60));
    String seconds = twoDigits(d.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  void initState() {
    _meditationBloc = MeditationBloc(MeditationRepoImpl());
    print('|-------------------------------------------------------|');
    print(
        '|-------------            ${widget.meditation.music}           ------------------|');
    print('|-------------------------------------------------------|');
    startMusic();

    super.initState();
  }

  startMusic() async {
    print('|-------------------------------------------------------|');
    print(
        '|-------------            ${_player.isPlaying}           ------------------|');
    print('|-------------------------------------------------------|');
    await _player.playAudio(
      AudioArguments(songsUrl: [widget.meditation.music], index: 0),
    );
  }

  stopMusic() async {
    await _player.stopAudio();
    print('|-------------------------------------------------------|');
    print('|-------------            7           ------------------|');
    print('|-------------------------------------------------------|');
    _player.dispose();
    print('|-------------------------------------------------------|');
    print('|-------------            8           ------------------|');
    print('|-------------------------------------------------------|');
  }

  @override
  void dispose() {
    stopMusic();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Level ${widget.meditation.level}',
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              children: [
                150.hGap,
                Container(
                  height: 230.h,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        widget.meditation.image,
                      ),
                    ),
                  ),
                ),
                20.hGap,
                Container(
                  height: 210.h,
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: TextWidget(
                    textContent: widget.meditation.quote,
                    tStyle: style.medium14!.copyWith(
                      color: Colors.black,
                    ),
                    overFlow: TextOverflow.ellipsis,
                  ),
                ),
                StreamBuilder(
                  stream: _player.positionStream,
                  builder: (context, snap) {
                    if (snap.connectionState == ConnectionState.active) {
                      if (snap.requireData == _player.totalDuration) {
                        _meditationBloc.add(MeditationCompletedEvent(
                            id: widget.meditation.level));
                      }
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextWidget(
                            textContent: formatDuration(snap.requireData),
                            tStyle: style.medium16!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          2.wGap,
                          CustomLottieAnimation(
                            height: 100.h,
                            width: 240.w,
                            assets: LottieAnimation.meditationAnimation,
                          ),
                          2.wGap,
                          TextWidget(
                            textContent: formatDuration(
                                _player.totalDuration! - snap.requireData),
                            tStyle: style.medium16!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      );
                    } else {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextWidget(
                            textContent: '00:00',
                            tStyle: style.medium16!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          2.wGap,
                          CustomLottieAnimation(
                            height: 100.h,
                            width: 240.w,
                            assets: LottieAnimation.meditationAnimation,
                          ),
                          2.wGap,
                          TextWidget(
                            textContent: '00:00',
                            tStyle: style.medium16!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      );
                    }
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
