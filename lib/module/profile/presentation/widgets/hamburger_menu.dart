import 'package:daiv/module/profile/presentation/screens/my_orders.dart';
import 'package:flutter/material.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';

class HamburgerMenu {

  static void show(BuildContext context) {
    final buttonData1 = [
      {'label': 'My Orders', 'icon': SvgIcons.myorders},
      {'label': 'Community Channel', 'icon': SvgIcons.languages},
      {'label': 'Coupons', 'icon': SvgIcons.coupons},
      {'label': 'Languages', 'icon': SvgIcons.languages},
      {'label': 'Account Setting', 'icon': SvgIcons.setting},
      {'label': 'Donations', 'icon': SvgIcons.donations},
      {'label': 'Help Centre', 'icon': SvgIcons.help},
    ];



    final buttonData2 = [
      {'label2': 'Terms & Conditions'},
      {'label2': 'Privacy Policy'},
      {'label2': 'Logout'},
    ];

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start, // Align items to the left
            children: [
              // Close Icon
              Align(
                alignment: Alignment.topRight,
                child:
                CustomSvgIcons(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    icon: SvgIcons.closeIcon,
                ),



              ),
              const SizedBox(height: 16), // Space after close icon
              // Column with buttons
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: buttonData1.map((button) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: TextButton.icon(
                      icon: CustomSvgIcons(
                        icon: button['icon'] as String,
                        height: 30,
                        width: 30,
                      ),
                      label: Text(
                        button['label']! as String,

                        style: style.bold18!.copyWith(
                          color: Colors.black,
                          // fontWeight: FontWeight.bold,
                        ),



                        // style: const TextStyle(
                        //   fontSize: 16,
                        //   color: Colors.black,
                        // ),
                      ),
                      onPressed: () {
                        switch (button['label']) {
                          case 'My Orders':
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) =>  MyOrders()),
                            );
                            break;
                          case 'Community Channel':
                          // Add navigation logic for Community Channel
                            break;
                          case 'Coupons':
                          // Add navigation logic for Coupons
                            break;
                          case 'Languages':
                          // Add navigation logic for Languages
                            break;
                          case 'Account Setting':
                          // Add navigation logic for Account Settings
                            break;
                          case 'Donations':
                          // Add navigation logic for Donations
                            break;
                          case 'Help Center':
                          // Add navigation logic for Help Center
                            break;
                          default:
                            print("No action defined for ${button['label']}");
                        }
                      },

                      style: TextButton.styleFrom(
                        alignment: Alignment.centerLeft, // Align the icon and text to the left
                      ),
                    ),
                  );
                }).toList(),
              ),


              Row(
                children: [

                  Expanded(
                    child: Container(
                      height: 1, // Divider height
                      color: Colors.grey.withOpacity(0.5),
                    ),
                  ),

                ],
              )
,



        Column(
        crossAxisAlignment: CrossAxisAlignment.start,
            children: buttonData2.map((button) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: TextButton(
              onPressed: () {
                switch (button['label2']) {
                  case 'My Orders':
                    print("My Orders button pressed");
                    break;
                  case 'Community Channel':
                    print("Community Channel button pressed");
                    break;
                  case 'Coupons':
                    print("Coupons button pressed");
                    break;
                  default:
                    print("No action defined for ${button['label2']}");
                }
              },
              style: TextButton.styleFrom(
                alignment: Alignment.centerLeft, // Align text to the left
              ),
              child: Text(
                button['label2']!, // Use 'label2' to match the key in `buttonData2`
                style: style.bold18!.copyWith(
                  color: Colors.black,
                ),
              ),
            ),
          );
        }).toList(),
        )

        ],
          ),
        );
      },
    );
  }
}


