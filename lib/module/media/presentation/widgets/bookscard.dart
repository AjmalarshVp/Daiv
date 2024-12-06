import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_card_gradients.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class BookButtonCard extends StatelessWidget {
  const BookButtonCard({
    super.key,
    required this.onPressed,
    required this.bookname,
    required this.author,
    required this.chapters,
    required this.thumbnail,
  });

  final VoidCallback onPressed;
  final String bookname;
  final String author;
  final String chapters;
  final String thumbnail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return GestureDetector(
      onTap: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          gradient: theme.extension<CustomCardTheme>()!.gameCardGradient,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          margin: const EdgeInsets.only(top: 1, left: 1, bottom: 1),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              // Positioned Badge (Image)
              Positioned(
                top: -5, // Distance from the top of the container
                right: 15, // Distance from the right of the container
                child: Image.asset(
                  AssetsPath.archivetick, // Ensure the path is correct
                  width: 30, // Adjust width as needed
                  height: 50, // Adjust height as needed
                ),
              ),
              // Main Content Container
              Container(
                width: 270.w,
                height: 80.h, // Increased height for more space
                padding:
                    const EdgeInsets.all(4), // Reduced padding to fit content
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xffF3F1EB).withOpacity(0.100),
                      const Color(0xff67687C).withOpacity(0.100),
                    ],
                    stops: const [0, 100],
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // Increased height for the image and use BoxFit.cover for good fit
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                            12), // Adjust the radius as needed
                        child: Image.asset(
                          thumbnail,
                          height: 260.h, // Further increased height of image
                          width: 70.w, // Adjusted width for better fit
                          fit: BoxFit.fitHeight, // Ensures the image fits well
                        ),
                      ),
                    ),

                    SizedBox(
                      width: 05.w, // Adjusted width for better fit
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          width: 120.0, // Set a width constraint as needed
                          child: Text(
                            bookname,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                            style: style.medium16!.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 120.0, // Set a width constraint as needed
                          child: Text(
                            author,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                            style: style.medium13!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 120.0, // Set a width constraint as needed
                          child: Text(
                            chapters,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
                            style: style.medium13!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
