import 'package:flutter/material.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../screens/follow.dart';

class followers_Container extends StatelessWidget {
  final int followers;
  final int following;

  const followers_Container({
    Key? key,
    required this.followers,
    required this.following,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        // border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [

          GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => FollowReport(type: 'Followers')
              ),
            );
  },
    child:
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$followers',
                style: style.extraBold18!.copyWith(
                  color: const Color(0xffAE6F29),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Followers",
                style: style.medium18!.copyWith(
                  color: const Color(0xffAE6F29),
                ),
              ),
            ],
          ),),




          Container(


            width: 1,
            height: 40,
            color: Colors.grey.shade300,
            margin: const EdgeInsets.symmetric(horizontal: 15),
          ),


      GestureDetector(


    onTap: () {
    Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => FollowReport(type: 'Following')
    ),
    );
          // Handle the tap event here
          print("Prize history container tapped!");
          // You can navigate to another page or perform any other action.
        },
        child:

          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$following',
                style: style.extraBold18!.copyWith(
                  color: const Color(0xffAE6F29),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Following",
                style: style.medium18!.copyWith(
                  color: const Color(0xffAE6F29),
                ),
              ),
            ],
          ),),
        ],
      ),
    );
  }
}
