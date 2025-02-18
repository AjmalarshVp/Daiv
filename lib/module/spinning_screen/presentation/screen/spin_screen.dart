import 'dart:async';
import 'dart:math';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../widget/spinning_wheel.dart';

class SpinnerScreen extends StatelessWidget {
  const SpinnerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              color: const Color(0xffB0F9D2),
              child: InkWell(
                  child: const Center(child: Text('B A S I C')),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Roulette()),
                    );
                  }),
            ),
          ),
          Expanded(
            child: Container(
              color: const Color(0xffDDC3FF),
              child: InkWell(
                  child: const Center(child: Text('R O U L E T T E')),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Roulette()),
                    );
                  }),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildNavigationButton({String? text, Function? onPressedFn}) {
    return ElevatedButton(
      // color: Color.fromRGBO(255, 255, 255, 0.3),
      // textColor: Colors.white,
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.circular(50.0),
      // ),
      onPressed: () {},
      child: Text(
        text ?? "AJmal",
        style: const TextStyle(color: Colors.white, fontSize: 18.0),
      ),
    );
  }
}

class Roulette extends StatelessWidget {
  final StreamController _dividerController = StreamController<int>();

  final _wheelNotifier = StreamController<double>();

  Roulette({super.key});

  dispose() {
    _dividerController.close();
    _wheelNotifier.close();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xffDDC3FF), elevation: 0.0),
      backgroundColor: const Color(0xffDDC3FF),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SpinningWheel(
              // width: 310,
              // height: 310,
              width: 330,
              height: 510,
              initialSpinAngle: _generateRandomAngle(),
              spinResistance: 0.6,
              canInteractWhileSpinning: false,
              dividers: 6,
              onUpdate: _dividerController.add,
              onEnd: _dividerController.add,
              secondaryImage: Image.asset("assets/images/spinner_arrow.png"
                  // 'assets/images/spinner_arrow.png',
                  ),
              secondaryImageHeight: 100,
              secondaryImageWidth: 300,
              // secondaryImageHeight: 110,
              // secondaryImageWidth: 110,
              shouldStartOrStop: _wheelNotifier.stream,
              image: Image.asset(
                'assets/images/Frame 1686564576.png',
                // height: 500,
                width: MediaQuery.of(context).size.width,
              ),
            ),
            const SizedBox(height: 30),
            StreamBuilder(
              stream: _dividerController.stream,
              builder: (context, snapshot) =>
                  snapshot.hasData ? RouletteScore(snapshot.data) : Container(),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              child: Text(appLocalization.start),
              onPressed: () =>
                  _wheelNotifier.sink.add(_generateRandomVelocity()),
            )
          ],
        ),
      ),
    );
  }

  double _generateRandomVelocity() => (Random().nextDouble() * 6000) + 2000;

  double _generateRandomAngle() => Random().nextDouble() * pi * 1;
}

class RouletteScore extends StatelessWidget {
  final int selected;

  final Map<int, String> labels = {
    1: "You will havea good day",
    2: 'You’ve earned 50 Mudras',
    3: 'Better Luck next time',
    4: 'You’ve earned 15 Mudras',
    5: 'You’ve earned 10 Mudras',
    6: 'You are lucky today',
  };

  RouletteScore(this.selected, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text('${labels[selected]}',
        style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 24.0));
  }
}
