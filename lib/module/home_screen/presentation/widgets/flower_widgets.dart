import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/widgets.dart';

class FlowerWidgets extends StatelessWidget {
  const FlowerWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            AssetsPath.flowerMala,
          ),
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}
