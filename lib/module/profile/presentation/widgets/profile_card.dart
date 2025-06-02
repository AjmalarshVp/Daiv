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
    print("<================ Building Profile Image Widget ================>");
    print("ProfilePic: ${widget.profilepic}, Gender: ${widget.gender}");

    bool isNetworkImage(String path) {
      return path.startsWith('http://') || path.startsWith('https://');
    }

    Widget getImage() {
      print("ProfilePic: '${widget.profilepic}', Gender: '${widget.gender}'");

      // If profile picture is available and it's not empty
      if (widget.profilepic != null && widget.profilepic!.isNotEmpty) {
        print("Profile picture exists, checking if it's a network image...");
        if (isNetworkImage(widget.profilepic!)) {
          print("Using network profile image: ${widget.profilepic}");
          return Image.network(
            widget.profilepic!,
            height: 100,
            width: 100,
            fit: BoxFit.cover,
          );
        } else {
          print("Using local profile image: ${widget.profilepic}");
          return Image.file(
            File(widget.profilepic!),
            height: 100,
            width: 100,
            fit: BoxFit.cover,
          );
        }
      } else {
        print(
            "No profile picture provided. Using default image based on gender...");
        print("Gender (lowercased): '${widget.gender.toLowerCase()}'");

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

    return CircleAvatar(
      backgroundColor: Colors.grey.shade300,
      radius: widget.isHome ? 30 : 30,
      // height: 100.h,
      // width: 100.w,
      // decoration: BoxDecoration(
      //   shape: BoxShape.circle,
      //   // border: Border.all(
      //   //   color: Colors.grey.shade300,
      //   //   width: 6,
      //   // ),
      // ),
      child: Padding(
        padding:  EdgeInsets.all(4.w),
        child: getImage(),
      ),
    );
  }
}
