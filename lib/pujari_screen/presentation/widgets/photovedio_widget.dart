import 'package:flutter/material.dart';

import '../../../utils/constants/assets_path.dart';

class PhotoVideoWidget extends StatefulWidget {
  final String image;

  const PhotoVideoWidget({Key? key,
    required this.image}) : super(key: key);

  @override
  State<PhotoVideoWidget> createState() => _PhotoVideoWidgetState();
}

class _PhotoVideoWidgetState extends State<PhotoVideoWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: const DecorationImage(
            image: AssetImage(AssetsPath.photovedio),
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
