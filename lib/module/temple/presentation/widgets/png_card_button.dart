import 'package:daiv/common_import.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class PngCardButton extends StatelessWidget {
  const PngCardButton(
      {super.key, required this.buttonIcon, required this.onPressed});

  final String buttonIcon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 65.h,
        width: 70.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.black26,
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.grey.withOpacity(0.5),
          //     spreadRadius: 0,
          //     blurRadius: 10,
          //     offset: const Offset(0, 5),
          //   ),
          // ],
          image: DecorationImage(
            image: AssetImage(
              buttonIcon,
            ),
          ),
        ),
      ),
    );
  }
}
