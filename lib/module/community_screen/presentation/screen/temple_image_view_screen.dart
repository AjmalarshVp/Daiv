//temple_image_view
import 'dart:io';

import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/community_screen/data/temple_image_view_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:glassmorphism_widgets/glassmorphism_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

class TempleImageViewScreen extends StatefulWidget {
  const TempleImageViewScreen({super.key, required this.args});

  final TempleImageViewScreenArgs args;

  @override
  State<TempleImageViewScreen> createState() => _TempleImageViewScreenState();
}

class _TempleImageViewScreenState extends State<TempleImageViewScreen> {
  late PageController _pageController;
  late int _currentPage;
  bool _isSharing = false;
  @override
  void initState() {
    super.initState();
    // Find the initial page index based on the single image passed
    // If the image is not found, default to 0
    _currentPage = widget.args.allImages.indexOf(widget.args.image);
    if (_currentPage == -1) {
      _currentPage = 0; // Fallback if the initial image isn't in the list
    }
    _pageController = PageController(initialPage: _currentPage);

    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    Future<void> downloadImage(BuildContext context, String imageUrl) async {
      try {
        if (Platform.isAndroid) {
          if (await Permission.storage.request().isGranted ||
              await Permission.manageExternalStorage.request().isGranted) {
            final downloadsPath = "/storage/emulated/0/Download";
            final filePath =
                '$downloadsPath/wallpaper_${DateTime.now().millisecondsSinceEpoch}.jpg';

            Dio dio = Dio();
            await dio.download(imageUrl, filePath);

            CustomSnackBar(
                context: context,
                message: 'Image downloaded successfully to Downloads')
                .showSuccess();
          } else {
            CustomSnackBar(context: context, message: 'Storage permission denied')
                .showError();
          }
        }
      } catch (e) {
        CustomSnackBar(context: context, message: 'Failed to download image')
            .showError();
      }
    }
    return CustomScaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // PageView for displaying images
          PageView.builder(
            controller: _pageController,
            itemCount: widget.args.allImages.length,
            itemBuilder: (context, index) {
              return Image.network(
                widget.args.allImages[index],
                fit: BoxFit.contain,
                width: size.width,
                height: size.height,
              );
            },
          ),
          SizedBox(
            height: 100.h,
            width: double.maxFinite,
            child: GlassAppBar(
              blur: 50,
              border: 0,
              leading: GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: const Icon(
                  CupertinoIcons.back,
                  color: Color(0xFF67687C),
                ),
              ),
              title: Row(
                children: [
                  CircleAvatar(
                    radius: 15,
                    backgroundImage: NetworkImage(widget.args.templeThumbImage),
                  ),
                  5.wGap,
                  Flexible(
                    child: Text(
                      widget.args.templeName,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const Spacer(),
                  CustomSvgIcons(
                    onTap: () {
                      final currentImageUrl = widget.args.allImages[_currentPage];
                      downloadImage(context, currentImageUrl);
                    },
                    icon: SvgIcons.downloadicon,
                    height: 20.h,
                    width: 20.w,
                  ),
                  10.wGap,
                  CustomSvgIcons(
                    onTap: () async {
                      if (!_isSharing) {
                        setState(() {
                          _isSharing = true;
                        });
                        await Share.share(appLocalizations
                            .videoShareTemplates);
                        setState(() {
                          _isSharing = false;
                        });
                      }
                    },
                    icon: SvgIcons.shareIcon,
                    height: 20.h,
                    width: 20.h,
                  ),
                ],
              ),
            ),
          ),
          // Left Arrow Icon
          Positioned(
            bottom: 20,
            left: 20,
            child: GestureDetector(
              onTap: _currentPage > 0
                  ? () {
                _pageController.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                );
              }
                  : null, // Disable if on the first page
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _currentPage > 0 ? theme.disabledColor : Colors.transparent, // Make border transparent if disabled
                  ),
                  color:Colors.transparent, // Add a slight background for visibility
                ),
                child: Icon(
                  CupertinoIcons.back,
                  color: _currentPage > 0 ? Colors.black : Colors.grey, // Grey out if disabled
                ),
              ),
            ),
          ),

          // Right Arrow Icon
          Positioned(
            bottom: 20,
            right: 20,
            child: GestureDetector(
              onTap: _currentPage < widget.args.allImages.length - 1
                  ? () {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOut,
                );
              }
                  : null, // Disable if on the last page
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _currentPage < widget.args.allImages.length - 1 ? theme.disabledColor : Colors.transparent,
                  ),
                  color:Colors.transparent,
                ),
                child: Icon(
                  CupertinoIcons.forward,
                  color: _currentPage < widget.args.allImages.length - 1 ? Colors.black : Colors.grey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}