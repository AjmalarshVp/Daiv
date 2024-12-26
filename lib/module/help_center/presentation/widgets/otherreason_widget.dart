import 'package:daiv/utils/extensions/num_extensions.dart';

import '../../../../common_import.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';

class OtherReasonWidget extends StatelessWidget {
  final TextEditingController controller;

  const OtherReasonWidget({
    required this.controller,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.hGap,
        TextWidget(
          textContent: 'Reason*',
          tStyle: style.bold16!.copyWith(color: Colors.black),
        ),
        10.hGap,
        Container(
          height: 105.h,
          width: MediaQuery.sizeOf(context).width,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xffACAEC3),
            ),
          ),
          child: TextField(
            controller: controller,
            style: style.medium14!.copyWith(color: Colors.black),
            maxLines: 6,
            decoration: const InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              hintText: 'Item defect',
            ),
          ),
        ),
      ],
    );
  }
}
