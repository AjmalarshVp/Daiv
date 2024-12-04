import 'dart:async';
import 'dart:math';

import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/spinning_screen/presentation/bloc/spinner_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../spin_cu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LuckyWheel Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  final ValueNotifier<int> _result = ValueNotifier<int>(0);
  late LuckyWheelController _wheelController;
  late SpinnerBloc _spinnerBloc;

  final List<String> petalTexts = [
    "You will have a good day",
    'You are lucky today',
    'You’ve earned 10 Mudras',
    'You’ve earned 15 Mudras',
    'Better Luck next time',
    'You’ve earned 50 Mudras',
  ];

  @override
  void initState() {
    super.initState();
    //   _wheelController = LuckyWheelController(
    //     vsync: this,
    //     totalParts: 6,
    //     onRotationEnd: (idx) {
    //       _result.value = idx;
    //     },
    //   );
    // }
    _wheelController = LuckyWheelController(
      vsync: this,
      totalParts: petalTexts.length,
      onRotationEnd: (idx) {
        _result.value = idx;
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('Congratulations!'),
              content: Text(
                'You got: ${petalTexts[_result.value]}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close the dialog
                  },
                  child: const Text('OK'),
                ),
              ],
            );
          },
        );
      },
    );
    _spinnerBloc = SpinnerBloc();
  }

  // @override
  // void dispose() {
  //   _wheelController.dispose();
  //   _result.dispose();
  //   super.dispose();
  // }

  void _startAndStopWheel() {
    _wheelController.reset(); // Reset the wheel
    _wheelController.start(); // Start spinning

    // Calculate a random time between 3 and 6 seconds for stopping
    final randomDuration = Random().nextInt(3) + 3; // Random duration

    Timer(Duration(seconds: randomDuration), () {
      // Stop the wheel at a random segment
      final stopIndex = Random().nextInt(petalTexts.length);
      _wheelController.stop(atIndex: stopIndex); // Stop at the calculated index
    });

    // Show dialog only after the wheel stops spinning
  }

  // void _startAndStopWheel() {
  //   _wheelController.reset(); // Reset the wheel
  //   _wheelController.start(); // Start spinning
  //
  //   // Calculate a random time between 3 and 6 seconds for stopping
  //   final randomDuration = ().nextInt(2) + 3;
  //
  //   Timer(Duration(seconds: randomDuration), () {
  //     // Stop the wheel at a random segment
  //     final stopIndex = Random().nextInt(petalTexts.length);
  //     _wheelController.stop(atIndex: stopIndex);
  //     print(".........Ajmal.............${petalTexts[stopIndex]}");
  //
  //     _spinnerBloc.add(SpinnerStartEvent(value: petalTexts[stopIndex]));
  //
  //
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocProvider(
      create: (context) => SpinnerBloc(),
      child: BlocListener<SpinnerBloc, SpinnerState>(
        listener: (context, state) {
          if (state is SpinnerValueState) {
            print("state.............${state.value}");
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(
            title: "Bhagya Chakra",
            backGroundColor: Colors.white,
          ),
          body: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(
                      AssetsPath.bg,
                    ),
                    fit: BoxFit.cover)),
            alignment: Alignment.center,
            child: Stack(
              children: [
                Column(
                  // mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Display the result dynamically
                    AnimatedBuilder(
                      animation: _result,
                      builder: (context, child) => Text(
                        petalTexts[_result.value],
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 10),
                      ),
                    ),

                    const SizedBox(height: 50),
                    Stack(
                      children: [
                        // The spinning wheel
                        LuckyWheel(
                          controller: _wheelController,
                          onResult: (result) {
                            _result.value = result;
                          },
                          child: Image.asset('assets/images/wit_ce.png',
                              width: MediaQuery.of(context).size.width,
                              height: MediaQuery.of(context).size.height / 2),
                        ),
                        // Center button for starting the spin
                        Positioned(
                          top: 10,
                          // bottom: MediaQuery.of(context).size.width * 0.9,
                          right: 0,
                          left: 0,
                          child: Container(
                            // alignment: Alignment.topRight,
                            child: GestureDetector(
                              onTap: _startAndStopWheel,
                              // Start and stop the wheel
                              child: Image.asset(
                                'assets/images/Group 1686561294.png',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "The stars align in your favor today, bringing opportunities for growth. Stay open to change, and you’ll find yourself closer to your personal goals.",
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .extension<TextStyleThemeExtension>()
                          ?.medium20!
                          .copyWith(color: Colors.black54, fontSize: 14),
                    ),
                    // const SizedBox(height: 50),
                    Spacer(),
                    // Start button
                    GestureDetector(
                        onTap: _startAndStopWheel,
                        child: CommonElevatedButton(
                          label: "Lucky Spin",
                          width: size.width - 50,
                        )

                        // Container(
                        //   padding:
                        //       const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        //   decoration: BoxDecoration(
                        //     color: Colors.white,
                        //     borderRadius: BorderRadius.circular(8),
                        //   ),
                        //   child: const Text(
                        //     'Start',
                        //     style: TextStyle(
                        //       color: Colors.black,
                        //       fontSize: 20,
                        //       fontWeight: FontWeight.bold,
                        //     ),
                        //   ),
                        // ),
                        ),
                    SizedBox(height: 60),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// class HomePage extends StatefulWidget {
//   const HomePage({Key? key}) : super(key: key);
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
//   final ValueNotifier<int> _result = ValueNotifier<int>(0);
//
//   late LuckyWheelController _wheelController;
//
//   @override
//   void initState() {
//     super.initState();
//     _wheelController = LuckyWheelController(
//       vsync: this,
//       totalParts: 6,
//       onRotationEnd: (idx) {
//         _result.value = idx;
//       },
//     );
//   }
//
//   final List<String> petalTexts = [
//     "You will havea good day",
//     'You are lucky today',
//     'You’ve earned 10 Mudras',
//     'You’ve earned 15 Mudras',
//     'Better Luck next time',
//     'You’ve earned 50 Mudras',
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: MediaQuery.of(context).size.width,
//         height: MediaQuery.of(context).size.height,
//         color: Colors.blue,
//         alignment: Alignment.center,
//         child: Stack(
//           children: [
//             Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 // Display the result dynamically
//                 AnimatedBuilder(
//                   animation: _result,
//                   builder: (context, child) => Text(
//                     petalTexts[_result.value],
//                     style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                         fontSize: 40),
//                   ),
//                 ),
//                 const SizedBox(height: 50),
//                 Stack(
//                   children: [
//                     // The spinning wheel
//                     LuckyWheel(
//                       controller: _wheelController,
//                       onResult: (result) {
//                         _result.value = result; // Update the result dynamically
//                       },
//                       child: Image.asset(
//                         'assets/images/bhagya_chakra.png',
//                         width: 300,
//                         height: 300,
//                       ),
//                     ),
//                     // Center button for starting the spin
//                     Container(
//                       width: 300,
//                       height: 300,
//                       alignment: Alignment.center,
//                       child: GestureDetector(
//                         onTap: () {
//                           _wheelController.reset(); // Reset the wheel
//                           _wheelController.start(); // Start spinning
//                         },
//                         child: Image.asset(
//                           'assets/images/roulette-center-300.png',
//                           width: 64,
//                           height: 64,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 50),
//                 // Start button
//                 GestureDetector(
//                   onTap: () {
//                     _wheelController.reset(); // Reset the wheel
//                     _wheelController.start(); // Start spinning
//                   },
//                   child: Container(
//                     padding:
//                     const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Text(
//                       'Start',
//                       style: TextStyle(
//                         color: Colors.black,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: MediaQuery.of(context).size.width,
//         height: MediaQuery.of(context).size.height,
//         color: Colors.blue,
//         alignment: Alignment.center,
//         child: Stack(
//           children: [
//             Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 AnimatedBuilder(
//                   animation: _result,
//                   builder: (context, child) => Text(
//                     petalTexts[_result.value],
//                     style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                         fontSize: 40),
//                   ),
//                 ),
//                 const SizedBox(height: 50),
//                 Stack(
//                   children: [
//                     LuckyWheel(
//                       controller: _wheelController,
//                       onResult: (result) {
//                         _result.value = result;
//                       },
//                       // child:
//                       // const SpinningWidget(
//                       //     width: 300, height: 300, totalParts: 8),
//                       child: Image.asset('assets/images/bhagya_chakra.png',
//                           width: 300, height: 300),
//                     ),
//                     Container(
//                       width: 300,
//                       height: 300,
//                       alignment: Alignment.center,
//                       child: GestureDetector(
//                         onTap: () {
//                           _wheelController.reset();
//                           _wheelController.start();
//                         },
//                         child: Image.asset(
//                             'assets/images/roulette-center-300.png',
//                             width: 64,
//                             height: 64),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 50),
//                 GestureDetector(
//                   onTap: () {
//                     _wheelController.reset();
//                     _wheelController.start();
//                   },
//                   child: Container(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Text(
//                       'Start',
//                       style: TextStyle(
//                         color: Colors.black,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 50),
//                 GestureDetector(
//                   onTap: () {
//                     _wheelController.stop();
//                     // _wheelController.stop(atIndex: 5);
//                   },
//                   child: Container(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Text(
//                       'Stop',
//                       style: TextStyle(
//                         color: Colors.black,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//
// class FlowerWheel extends StatefulWidget {
//   @override
//   _FlowerWheelState createState() => _FlowerWheelState();
// }
//
// class _FlowerWheelState extends State<FlowerWheel> {
//   int selectedIndex = -1; // No petal selected initially.
//   final List<String> petalTexts = [
//     "Good Luck",
//     "Earn 50 Points",
//     "Try Again",
//     "Earn 15 Points",
//     "Earn 10 Points",
//     "Lucky Day",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Flower Wheel"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       backgroundColor: Colors.white,
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             GestureDetector(
//               onTap: () {
//                 // Simulate spinning and selecting a random index
//                 setState(() {
//                   selectedIndex = Random().nextInt(petalTexts.length);
//                 });
//               },
//               child: CustomPaint(
//                 size: Size(300, 300),
//                 painter: FlowerPainter(
//                   petalCount: petalTexts.length,
//                   selectedIndex: selectedIndex,
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             Text(
//               selectedIndex != -1 ? petalTexts[selectedIndex] : "Spin the Wheel!",
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class FlowerPainter extends CustomPainter {
//   final int petalCount;
//   final int selectedIndex;
//
//   FlowerPainter({required this.petalCount, required this.selectedIndex});
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final Paint paint = Paint()
//       ..color = Colors.grey.shade200
//       ..style = PaintingStyle.fill;
//
//     final Paint borderPaint = Paint()
//       ..color = Colors.black
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 2;
//
//     final double radius = size.width / 2;
//     final Offset center = Offset(size.width / 2, size.height / 2);
//     final double anglePerPetal = 2 * pi / petalCount;
//
//     for (int i = 0; i < petalCount; i++) {
//       final isSelected = i == selectedIndex;
//       final petalColor = isSelected ? Colors.orange.shade300 : Colors.grey.shade300;
//
//       final Path petalPath = Path();
//       final double startAngle = anglePerPetal * i;
//       final double endAngle = startAngle + anglePerPetal;
//
//       final Offset startPoint = Offset(
//         center.dx + radius * cos(startAngle),
//         center.dy + radius * sin(startAngle),
//       );
//
//       final Offset endPoint = Offset(
//         center.dx + radius * cos(endAngle),
//         center.dy + radius * sin(endAngle),
//       );
//
//       final Offset controlPoint1 = Offset(
//         center.dx + (radius * 1.2) * cos(startAngle + anglePerPetal / 3),
//         center.dy + (radius * 1.2) * sin(startAngle + anglePerPetal / 3),
//       );
//
//       final Offset controlPoint2 = Offset(
//         center.dx + (radius * 1.2) * cos(startAngle + 2 * anglePerPetal / 3),
//         center.dy + (radius * 1.2) * sin(startAngle + 2 * anglePerPetal / 3),
//       );
//
//       petalPath.moveTo(center.dx, center.dy);
//       petalPath.lineTo(startPoint.dx, startPoint.dy);
//       petalPath.cubicTo(
//           controlPoint1.dx, controlPoint1.dy, controlPoint2.dx, controlPoint2.dy, endPoint.dx, endPoint.dy);
//       petalPath.close();
//
//       paint.color = petalColor;
//       canvas.drawPath(petalPath, paint);
//       canvas.drawPath(petalPath, borderPaint);
//
//       // Draw text on each petal
//       final TextSpan span = TextSpan(
//         style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
//         text: (i + 1).toString(),
//       );
//       final TextPainter textPainter = TextPainter(
//         text: span,
//         textAlign: TextAlign.center,
//         textDirection: TextDirection.ltr,
//       );
//       textPainter.layout();
//
//       final Offset textOffset = Offset(
//         center.dx + (radius * 0.7) * cos(startAngle + anglePerPetal / 2) - textPainter.width / 2,
//         center.dy + (radius * 0.7) * sin(startAngle + anglePerPetal / 2) - textPainter.height / 2,
//       );
//
//       textPainter.paint(canvas, textOffset);
//     }
//
//     // Draw the center circle
//     final Paint centerCirclePaint = Paint()..color = Colors.white;
//     canvas.drawCircle(center, radius * 0.3, centerCirclePaint);
//     canvas.drawCircle(center, radius * 0.3, borderPaint);
//   }
//
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => true;
// }
