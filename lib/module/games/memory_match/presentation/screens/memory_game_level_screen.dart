import 'dart:math';

import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';

class MemoryGameLevelScreen extends StatefulWidget {
  const MemoryGameLevelScreen({super.key});

  @override
  State<MemoryGameLevelScreen> createState() => _MemoryGameLevelScreenState();
}

class _MemoryGameLevelScreenState extends State<MemoryGameLevelScreen>
    with SingleTickerProviderStateMixin {
  late List<String> _cardData;
  late List<bool> _cardFlipped;
  late List<bool> _cardMatched;

  int? _firstSelectedIndex;
  int? _secondSelectedIndex;

  bool _isBusy = false;

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    _cardData = List<String>.generate(8, (index) => '🦄${index + 1}');
    _cardData = [..._cardData, ..._cardData]; // duplication is happening here
    _cardData.shuffle(Random());
    _cardFlipped = List<bool>.filled(_cardData.length, false);
    _cardMatched = List<bool>.filled(_cardData.length, false);
    _firstSelectedIndex = null;
    _secondSelectedIndex = null;
  }

  void _onCardTapped(int index) {
    if (_isBusy || _cardFlipped[index] || _cardMatched[index]) return;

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

    if (_cardData[firstIndex] == _cardData[secondIndex]) {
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Memory Match Game'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _initializeGame();
          });
        },
        child: const Icon(Icons.refresh, color: Colors.white),
      ),
    );
  }

  Widget _buildCard(int index) {
    if (_cardMatched[index]) {
      return Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          _cardData[index],
          style: const TextStyle(fontSize: 24, color: Colors.white),
        ),
      );
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _cardFlipped[index] ? Colors.blue : Colors.grey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: _cardFlipped[index]
          ? Text(
              _cardData[index],
              style: const TextStyle(fontSize: 24, color: Colors.white),
            )
          : const Icon(Icons.help, color: Colors.white, size: 32),
    );
  }
}
