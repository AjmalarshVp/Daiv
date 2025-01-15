import 'dart:io';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';

class ProfileImageWidget extends StatefulWidget {
  final String gender;
  final String? profilepic;

  const ProfileImageWidget({Key? key, required this.gender, this.profilepic})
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
      // If profile picture is available and it's not empty
      if (widget.profilepic != null && widget.profilepic!.isNotEmpty) {
        // If it's a network image, return Image.network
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
        // If no profile picture is provided, use gender-based default images
        print("Using default image based on gender");
        switch (widget.gender.toLowerCase()) {
          case 'male':
            return CustomSvgIcons(
              icon: SvgIcons.maleIcon,
              height: 67,
              width: 67,
            );
          case 'female':
            return CustomSvgIcons(
              icon: SvgIcons.femaleIcon,
              height: 67,
              width: 67,
            );
          case 'others':
            return CustomSvgIcons(
              icon: SvgIcons.othersIcon,
              height: 67,
              width: 67,
            );
          default:
            return CustomSvgIcons(
              icon: SvgIcons.maleIcon,
              height: 67,
              width: 67,
            );
        }
      }
    }

    return Container(
      // height: 100.h,
      // width: 100.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.grey.shade300,
          width: 6,
        ),
      ),
      child: ClipOval(
        child: getImage(),
      ),
    );
  }
}
