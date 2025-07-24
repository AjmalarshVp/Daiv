import 'package:daiv/common_import.dart';
import 'package:daiv/module/home_screen/presentation/widgets/create_temple.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class BorderGradientButton extends StatelessWidget {
  final String txt;
  final void Function() onTap;
  final double width;
  final Widget? widget;

  const BorderGradientButton({
    super.key,
    required this.txt,
    required this.onTap,
    this.width = 120,
    this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.transparent.withOpacity(0.3),
            spreadRadius: 4,
            blurRadius: 10,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: SizedBox(
        height: 50.h,
        child: UnicornOutlineButton(
          strokeWidth: 2,
          radius: 10,
          gradient: const LinearGradient(
            colors: [
              //
              Color(0xffF2CF66),
              Color(0xffFFEAAE),
              Color(0xffCD9738)
            ],
          ),
          onPressed: onTap,
          child: widget ?? Text(txt, style: const TextStyle(fontSize: 16)),
        ),
      ),
    );
  }
}
