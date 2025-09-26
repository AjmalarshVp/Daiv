import 'package:daiv/common_import.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerBodyWidget extends StatelessWidget {
  final Widget shimmerWidget;
  final Color? highlightColor;

  const ShimmerBodyWidget({
    super.key,
    required this.shimmerWidget,
    this.highlightColor,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xff17171F).withOpacity(0.9),
      highlightColor: highlightColor?.withOpacity(0.5) ??
          Color(0xff67687C).withOpacity(0.4),
      child: shimmerWidget,
    );
  }
}
