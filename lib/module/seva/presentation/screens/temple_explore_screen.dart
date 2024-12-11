import 'package:daiv/module/seva/presentation/widgets/temple_landing_explore_widget.dart';
import 'package:flutter/material.dart';
import '../../data/temple_explore_model.dart';
import '../widgets/temple_explore_widget.dart';

class TempleExploreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<Temple> temples = [
      Temple(
          name: 'Shri Ram Mandir',
          image: 'assets/png/shri_ram_mandir.png',
          deity: 'Lord Ram',
          rating: 4.8,
          location: 'Varanasi',
          icon: 'heart.svg'),
      Temple(
          name: 'Brahadeshwara Temple',
          image: 'assets/png/brahadeshwara_temple.png',
          deity: 'Lord Shiva',
          rating: 4.7,
          location: 'Thanjavur, Tamil Nadu',
          icon: 'heart.svg'),
      Temple(
          name: 'Meenakshi Amman Temple',
          image: 'assets/png/meenakshi_amman_temple.png',
          deity: 'Goddess Meenakshi',
          rating: 4.9,
          location: 'Madurai, Tamil Nadu',
          icon: 'heart.svg'),
    ];

    return TempleExploreLandingWidget(temples: temples);
  }
}
