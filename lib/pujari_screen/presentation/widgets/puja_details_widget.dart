import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';

class PujaDetailsWidget extends StatefulWidget {
  final List<String> imageUrls;
  final String categoryText;
  final String imagePath;
  final String description;

  const PujaDetailsWidget({
    Key? key,
    required this.imageUrls,
    required this.categoryText,
    required this.imagePath,
    required this.description,
  }) : super(key: key);

  @override
  _PujaDetailsWidgetState createState() => _PujaDetailsWidgetState();
}

class _PujaDetailsWidgetState extends State<PujaDetailsWidget> {
  int _currentIndex = 0;
  int quantity = 0;

  void decrementQuantity() {
    if (quantity > 0) {
      setState(() {
        quantity--;
      });
    }
  }

  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 258,
          child: PageView.builder(
            itemCount: widget.imageUrls.length + 1, // +1 to account for the first image
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              if (index == 0) {
                // First slide - show imagePath
                return Image.asset(
                  widget.imagePath,
                  width: 343,
                  height: 245,
                  fit: BoxFit.contain,
                );
              } else {
                // Subsequent slides - show imageUrls
                return Image.asset(
                  widget.imageUrls[index - 1], // Subtract 1 to get the correct index for imageUrls
                  width: 343,
                  height: 245,
                  fit: BoxFit.contain,
                );
              }
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.imageUrls.length + 1, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              width: _currentIndex == index ? 12.0 : 8.0,
              height: 8.0,
              decoration: BoxDecoration(
                color: _currentIndex == index ? Color(0xFF8C5E26) : Colors.grey,
                shape: BoxShape.circle,
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    widget.categoryText,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  SvgPicture.asset(
                    SvgIcons.favIcon,
                    height: 24,
                    width: 24,
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  SvgPicture.asset(
                    SvgIcons.shareIcon,
                    height: 24,
                    width: 24,
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                widget.description,
                style: const TextStyle(
                  fontSize: 14,
                  fontFamily: 'Manrope',
                  color: Color(0xFF67687C),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
