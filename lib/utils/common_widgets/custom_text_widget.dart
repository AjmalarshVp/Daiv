
import '../../common_import.dart';
import '../size_util.dart';

class TextWidget extends StatelessWidget {
  final String textContent;
  final TextStyle tStyle;
  final TextAlign? tAlign;
  final int? maxLines;
  final String? semanticsLabel;
  final TextOverflow? overFlow;


  const TextWidget({
    super.key,
    required this.textContent,
    required this.tStyle,
    this.semanticsLabel,
    this.tAlign = TextAlign.center,
    this.maxLines,
    this.overFlow,

  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double scaledFontSize =
        (screenWidth * ((tStyle.fontSize ?? 0) / SizeUtil.baseWidth));

    return Text(
      textContent,
      textAlign: tAlign,
      style: tStyle.copyWith(fontSize: scaledFontSize),
      maxLines: maxLines,
      overflow: overFlow,
    );
  }
}
