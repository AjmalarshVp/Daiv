import 'package:flutter_svg/svg.dart';

import '../../../../common_import.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';

class ProfileImageWidget extends StatelessWidget {
  final String? profilepic;
  final String gender;

  const ProfileImageWidget({super.key, required this.gender, this.profilepic});

  @override
  Widget build(BuildContext context) {
    String getImage() {
      if (profilepic != null && profilepic!.isNotEmpty) {
        return profilepic!;
      } else {
        switch (gender.toLowerCase()) {
          case 'male':
            return SvgIcons.maleIcon;
          case 'female':
            return SvgIcons.femaleIcon;
          default:
            return SvgIcons.othersIcon;
        }
      }
    }

    return SvgPicture.asset(
      getImage(),
      height: 140,
      width: 140,
      fit: BoxFit.contain,
    );
  }
}