//temple_image_view_screen_args.dart
class TempleImageViewScreenArgs {
  final String image; // The initially selected image
  final List<String> allImages; // All images in the carousel
  final String templeThumbImage;
  final String templeName;

  TempleImageViewScreenArgs({
    required this.image,
    required this.allImages,
    required this.templeThumbImage,
    required this.templeName,
  });
}