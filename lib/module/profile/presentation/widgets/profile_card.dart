import 'dart:io';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/assets_path.dart';

class ProfileImageWidget extends StatefulWidget {
  final String gender;
  final String? profilepic;
  final bool isHome;

  const ProfileImageWidget(
      {Key? key, required this.gender, this.profilepic, this.isHome = false})
      : super(key: key);

  @override
  _ProfileImageWidgetState createState() => _ProfileImageWidgetState();
}

class _ProfileImageWidgetState extends State<ProfileImageWidget> {
  @override
  Widget build(BuildContext context) {
    bool isNetworkImage(String path) {
      return path.startsWith('http://') || path.startsWith('https://');
    }

    Widget getImage() {
      // If profile picture is available and it's not empty
      if (widget.profilepic != null && widget.profilepic!.isNotEmpty) {
        if (isNetworkImage(widget.profilepic!)) {
          return Image.network(
            widget.profilepic!,
            // height: 100,
            // width: 100,
            fit: BoxFit.fill,
          );
        } else {
          return Image.file(
            File(widget.profilepic!),
            height: 100,
            width: 100,
            fit: BoxFit.cover,
          );
        }
      } else {
        switch (widget.gender.trim().toLowerCase()) {
          case 'male':
            return CustomSvgIcons(
              icon: SvgIcons.maleIcon,
              height: 67.h,
              width: 67.w,
            );
          case 'female':
            return Image.asset(
              AssetsPath.female_icon,
              height: 67.h,
              width: 67.w,
            );
          case 'other':
            return CustomSvgIcons(
              icon: SvgIcons.othersIcon,
              height: 67.h,
              width: 67.w,
            );
          default:
            return CustomSvgIcons(
              icon: SvgIcons.othersIcon,
              height: 67.h,
              width: 67.w,
            );
        }
      }
    }

    return widget.isHome
        ? CircleAvatar(
            backgroundColor: Colors.grey.shade300,
            radius: widget.isHome ? 30 : 30,
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: getImage(),
            ),
          )
        : Container(
            height: 80.h,
            width: 70.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.grey.shade300,
                width: 1,
              ),
            ),
            child: ClipOval(
              child: getImage(),
            ),
          );
    ;
  }
}
