import 'dart:async';
import 'dart:math';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/config/ui_themes/theme.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/domain/memory_game_repo_impl.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/model/memory_game_model.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/presentation/arguments/memory_game_argu.dart';
import 'package:daiv/module/game/presentation/screens/memory_match/presentation/bloc/memory_game_bloc.dart';
import 'package:daiv/module/game/presentation/widgets/game_dialog_box.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MemoryGameScreen extends StatefulWidget {
  const MemoryGameScreen({super.key, required this.images});

  final MemoryGameArgument images;

  @override
  State<MemoryGameScreen> createState() => _MemoryGameScreenState();
}

class _MemoryGameScreenState extends State<MemoryGameScreen>
    with SingleTickerProviderStateMixin {
  late MemoryGameBloc _bloc;
  late List<AllGameImage> _cardData;
  late List<bool> _cardFlipped;
  late List<bool> _cardMatched;

  int? _firstSelectedIndex;
  int? _secondSelectedIndex;

  bool _isBusy = false;

  @override
  void initState() {
    super.initState();
    _bloc = MemoryGameBloc(MemoryGameRepoImpl());
    _initializeGame();
  }

  void _initializeGame() {
    _cardData = widget.images.image;
    // _cardData = List<String>.generate(3, (index) => '🦄${index + 1}');
    // _cardData = [..._cardData, ..._cardData]; // duplication is happening here
    _cardData.shuffle(Random());
    _cardFlipped = List<bool>.filled(_cardData.length, false);
    _cardMatched = List<bool>.filled(_cardData.length, false);
    _firstSelectedIndex = null;
    _secondSelectedIndex = null;
    _startTimer();
  }

  void _startTimer() {
    _remainingTime =
        memoryGamePlayDurationMap[widget.images.currentLevel] ?? 30;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _remainingTime--;
      });

      if (_remainingTime <= 0) {
        _timer.cancel();
        // _showLoseDialog();
        GameDialogBox.showFailureDialog(context,
            buttonName: AppLocalizations.of(context)!.tryAgain,
            desc: AppLocalizations.of(context)!.tryAgainMakeItCount, onTap: () {
          widget.images.context
              .read<MemoryGameBloc>()
              .add(GetMemoryGameEvent());
          context.pushReplacement(
            Routes.memoryGameScreen,
            extra: MemoryGameArgument(
              image: widget.images.image,
              id: widget.images.id,
              currentLevel: widget.images.currentLevel,
              allLevels: widget.images.allLevels,
              context: widget.images.context,
            ),
          );
        });
      }
    });
  }

  void _onCardTapped(int index) {
    if (_isBusy ||
        _cardFlipped[index] ||
        _cardMatched[index] ||
        _remainingTime <= 0) return;

    setState(() {
      _cardFlipped[index] = true;

      if (_firstSelectedIndex == null) {
        _firstSelectedIndex = index;
        debugPrint('first ind => $_firstSelectedIndex');
      } else {
        _secondSelectedIndex = index;
        debugPrint('second ind => $_secondSelectedIndex');
        _checkForMatch();
      }
    });
  }

  void _checkForMatch() {
    final firstIndex = _firstSelectedIndex!;
    final secondIndex = _secondSelectedIndex!;

    if (_cardData[firstIndex].pairId == _cardData[secondIndex].pairId) {
      setState(() {
        _cardMatched[firstIndex] = true;
        _cardMatched[secondIndex] = true;
      });
    } else {
      _isBusy = true;
      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          _cardFlipped[firstIndex] = false;
          _cardFlipped[secondIndex] = false;
          _isBusy = false;
        });
      });
    }
    _firstSelectedIndex = null;
    _secondSelectedIndex = null;
    isGameComplete();
  }

  late Timer _timer;
  int _remainingTime = 30; // Countdown timer starts at 30 seconds

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: '${appLocalization.level} ${widget.images.currentLevel}',
        action: [
          const Icon(Icons.access_time_outlined),
          5.wGap,
          Text('00 : ${_remainingTime.toString().padLeft(2, '0')}'),
          10.wGap,
        ],
      ),
      body: Stack(
        children: [
          // Image.asset(
          //   AssetsPath.signUpCover,
          //   fit: BoxFit.cover,
          //   width: double.maxFinite,
          //   height: size.height,
          // ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                5.hGap,
                Container(
                  margin: const EdgeInsets.only(left: 10),
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF000000).withOpacity(0.14),
                        blurRadius: 3,
                        spreadRadius: 1,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(12),
                  alignment: Alignment.center,
                  child: Text(
                    '${_cardMatched.where((isMatched) => isMatched).length ~/ 2} / ${_cardData.length ~/ 2}',
                    style: style.bold14,
                  ),
                ),
                10.hGap,
                Expanded(
                  child: GridView.builder(
                    shrinkWrap: true,
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: _cardData.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => _onCardTapped(index),
                        child: _buildCard(index),
                      );
                    },
                  ),
                ),
                10.hGap,
                Container(
                  width: double.maxFinite,
                  alignment: Alignment.center,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF3F1EB),
                  ),
                  child: Text(
                    appLocalization.pairTheDeities,
                    style: style.bold18,
                  ),
                ),
                20.hGap,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(int index) {
    if (_cardMatched[index]) {
      // Its the code for matched pieces.
      // return Container(
      //   alignment: Alignment.center,
      //   decoration: BoxDecoration(
      //     color: Colors.green,
      //     borderRadius: BorderRadius.circular(8),
      //     // border: Border.all(
      //     //   color: themeData.primaryColor,
      //     //   width: 1,
      //     // ),
      //   ),
      //   child: Text(
      //     _cardData[index],
      //     style: const TextStyle(fontSize: 24, color: Colors.black),
      //   ),
      // );
      return const SizedBox.shrink();
    }
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color:
            _cardFlipped[index] ? Colors.transparent : themeData.primaryColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: themeData.primaryColor,
          width: 1,
        ),
      ),
      child: _cardFlipped[index]
          ? Image.network(
              _cardData[index]
                  .filePath, // here change text to image --------------------------------------------------
            )
          : null,
    );
  }

  bool isGameComplete() {
    final completed =
        _cardMatched.where((isMatched) => isMatched).length ~/ 2 ==
            (_cardData.length ~/ 2);
    if (completed) {
      _timer.cancel(); // Stop the timer
      // _showWinDialog();
      _bloc.add(PostCompleteGameEvent(
          id: widget.images.id,
          duration: _remainingTime,
          level: widget.images.currentLevel));

      GameDialogBox.showWohDialog(context,
          desc: AppLocalizations.of(context)!.congratsLevelledUp,
          buttonName: AppLocalizations.of(context)!.goToLevels,
          coins: memoryGameCoinMap[widget.images.currentLevel] ?? 0, onTap: () {
        context.pop();
        context.pop();
        if (widget.images.currentLevel - 1 < widget.images.allLevels.length) {
          // BlocProvider.of<MemoryGameBloc>(widget.images.context)
          //     .add(GetMemoryGameEvent());
          // context.pushReplacement(
          //   Routes.memoryGameScreen,
          //   extra: MemoryGameArgument(
          //     image:
          //         widget.images.allLevels[widget.images.currentLevel].allImages,
          //     id: widget.images.allLevels[widget.images.currentLevel].id,
          //     nextId:
          //         (widget.images.currentLevel < widget.images.allLevels.length)
          //             ? widget.images.allLevels[widget.images.currentLevel]
          //                 .sequenceLevel
          //             : null,
          //     currentLevel: widget
          //         .images.allLevels[widget.images.currentLevel].sequenceLevel,
          //     allLevels: widget.images.allLevels,
          //     context: widget.images.context,
          //   ),
          // );
        } else {
          // context.pop();
          // context.pop();
        }
      });
    }
    return completed;
  }
}
