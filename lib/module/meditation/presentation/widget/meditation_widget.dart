import 'package:flutter/material.dart';

class MeditationContainer extends StatefulWidget {
  const MeditationContainer({Key? key}) : super(key: key);

  @override
  State<MeditationContainer> createState() => _MeditationContainerState();
}

class _MeditationContainerState extends State<MeditationContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Mindful Arcade",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            '"Tune in, focus, and let the sound guide you to serenity!"',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
