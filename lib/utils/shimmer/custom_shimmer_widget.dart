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
      baseColor: Colors.grey.shade300,
      highlightColor:Colors.grey.shade300,
      child: shimmerWidget,
    );
  }
}
