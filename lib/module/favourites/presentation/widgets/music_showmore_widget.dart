import 'package:flutter/material.dart';

import '../../data/music_model.dart';

class MusicShowmoreWidget extends StatefulWidget {
  final List<MusicItem> musicItems;

  const MusicShowmoreWidget({Key? key, required this.musicItems})
      : super(key: key);

  @override
  State<MusicShowmoreWidget> createState() => _MusicShowmoreWidgetState();
}

class _MusicShowmoreWidgetState extends State<MusicShowmoreWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [],
    );
  }
}
