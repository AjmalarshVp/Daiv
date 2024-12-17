import 'package:flutter/material.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/assets_path.dart';
import '../widgets/notification_card.dart';

class NotificationAll extends StatefulWidget {
  @override
  _NotificationAllState createState() => _NotificationAllState();
}

class _NotificationAllState extends State<NotificationAll> {
  String selectedType = 'All'; // Default selection

  @override
  Widget build(BuildContext context) {
    // Category buttons
    final categories = ['All', 'Seva', 'Prasad', 'Donation', 'Offers', 'Orders'];
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Notifications',
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AssetsPath.bg),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              children: [
                // Horizontal Scrollable Category Buttons
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories.map((category) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedType = category; // Update selected category
                          });
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                          child: selectedType == category
                              ?Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300, // Background color
                              borderRadius: BorderRadius.circular(8), // Rounded corners
                            ),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedType = category; // Update selected category
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16), // Add some padding for text
                                child: Center(
                                  child:

                                  TextWidget(
                                    textContent: category,
                                    tStyle: style.regular14!.copyWith(
                                      color: Colors.black,
                                    ),
                                  ),






                                ),
                              ),
                            ),
                          )

                              : Container(
                            // height: 40,
                            // width: double.infinity, // Takes the full width of the parent
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFFFFFFF),
                                  Color(0x1E1E1E00),
                                  Color(0xFFFFFFFF),
                                  Color(0x1E1E1E00),
                                  Color(0x1E1E1E00),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                             borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: Container(
                                decoration: BoxDecoration(
                                 borderRadius: BorderRadius.circular(8),
                                  color: Colors.white,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10),

                                  child:

                                  TextWidget(
                                    textContent: category,
                                    tStyle: style.regular14!.copyWith(
                                      color: Colors.black,
                                    ),
                                  ),





                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                20.hGap,

                // Body Section
                Expanded(
                  child: Column(
                    children: [
                      Container(
                      
                        color: Colors.blueGrey[100], // Adjust this color if needed
                        child: Center(
                          child:


                          TextWidget(
                            textContent:    'Selected Category: $selectedType',
                            tStyle: style.regular14!.copyWith(
                              color: Color(0xffAE6F29),
                            ),
                          ),



                        ),
                      ),


                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: NotificationCardS(onPressed: () {  }, mudras: 300,),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
