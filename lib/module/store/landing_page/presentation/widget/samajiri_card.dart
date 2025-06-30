import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class SamajiriCardWidget extends StatelessWidget {
  const SamajiriCardWidget(
      {super.key,
      required this.imageUrl,
      required this.title,
      required this.onTap,
      required this.price});

  final Function onTap;
  final String price;
  final String imageUrl;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return GestureDetector(
      onTap: () => onTap.call(),
      child: Padding(
        padding: EdgeInsets.only(left: 1.w),
        child: Card(
          child: Stack(
            children: [
              Container(
                width: 145.w,
                height: 183.h,
                margin: EdgeInsets.only(top: 10.w, left: 10.w, right: 10.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                child: Container(
                  height: 60.h,
                  width: 157.w,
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
                          style: style.bold12!
                              .copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text("Starts from: ${price}", style: style.regular11),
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
