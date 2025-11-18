import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class PujariCardWidget extends StatelessWidget {
  const PujariCardWidget(
      {super.key,
      required this.assets,
      required this.title,
      required this.onTap,
      required this.onButtonTap,
      required this.price});

  final Function onTap;
  final Function onButtonTap;
  final String assets;
  final String title;
  final double price;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return GestureDetector(
      onTap: () => onTap.call(),
      child: DecoratedBox(
        decoration: const BoxDecoration(),
        // decoration: BoxDecoration(
        //   borderRadius: BorderRadius.circular(13),
        //   gradient: LinearGradient(
        //     begin: Alignment.topCenter,
        //     end: Alignment.bottomCenter,
        //     colors: [
        //       const Color(0xffffffff).withOpacity(0.50),
        //       const Color(0xff1E1E1E).withOpacity(0.100),
        //       const Color(0xffffffff).withOpacity(0.60),
        //     ],
        //   ),

        child: Card(
          child: Stack(
            children: [
              Container(
                width: 162.w,
                height: 200.h,
                margin: const EdgeInsets.all(0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  image: DecorationImage(
                    image: NetworkImage(assets),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                child: Container(
                  height: 60.h,
                  width: 162.w,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(
                      Radius.circular(12),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 10.w, top: 10.h),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          style: style.bold14,
                        ),
                        Text("Starts from Rs  $price/-",
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFFB3B3B3),
                            )),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
