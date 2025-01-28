import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class CardButton extends StatelessWidget {
  const CardButton(
      {super.key, required this.buttonIcon, required this.onPressed});

  final String buttonIcon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 56.h,
        width: 56.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: const Color(0xffECBBB2),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: CustomSvgIcons(
          height: 30.h,
          icon: buttonIcon,
        ),
      ),
    );
  }
}
