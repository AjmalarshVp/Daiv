import 'package:flutter/material.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/assets_path.dart';
import '../widgets/notification_card.dart';

class NotificationItem {
  final String title;
  final String timestamp;
  final String description;
  final String buttonText;
  final String imagePath;
  final VoidCallback onPressed;
  final String category;

  NotificationItem({
    required this.title,
    required this.timestamp,
    required this.description,
    required this.buttonText,
    required this.imagePath,
    required this.onPressed,
    required this.category,
  });
}

class NotificationAll extends StatefulWidget {
  @override
  _NotificationAllState createState() => _NotificationAllState();
}

class _NotificationAllState extends State<NotificationAll> {
  String selectedType = 'All';

  final List<NotificationItem> notifications = [
    NotificationItem(
      title: "Horoscope",
      category: "All",
      timestamp: "9:45 AM  |  22 Nov 2024",
      buttonText: "Read More",
      description:
          "You and your partner will have a great day as the moons position is right below the numon stars",
      imagePath: AssetsPath.mudraTopCoin,
      onPressed: () {},
    ),
    NotificationItem(
      title: "Annadhanam",
      category: "Seva",
      timestamp: "9:45 AM  |  22 Nov 2024",
      description:
          "23/11/2024-Maha Anadhanam at Marudhamalai Temple, Coimbatore",
      buttonText: "Book Seva",
      imagePath: "",
      onPressed: () {
        print("Check Offer clicked!");
      },
    ),
    NotificationItem(
      title: "Abhishekam",
      category: "Seva",
      timestamp: "9:45 AM  |  22 Nov 2024",
      buttonText: "Book Seva",
      description: "16/11/2024- Abhishekam at Meenakshi Temple, Madhurai",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Special Seva",
      category: "Seva",
      timestamp: "10:45 AM  |  22 Nov 2024",
      description:
          "22/11/2024- Special Seva at Kukke Subhramaya Temple, Subhramaya",
      buttonText: "Book Seva",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Sri Krishna Temple",
      category: "Prasad",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Sri Krishna Puja Prasad (Laddu) will be Delivered on 22/11/2024",
      buttonText: "Trcak Order",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Anjaneya Temple",
      category: "Prasad",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Anjaneya Abhisheka Prasad (panchakajjaya) will be Delivered on 20/11/2024",
      buttonText: "Trcak Order",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Maha Ganapathi Temple (Delivered)",
      category: "Prasad",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Maha Ganapathi Seva Prasada (Boondhi) Delivered on 10/11/2024",
      buttonText: "Trcak Order",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Sri Krishna Temple",
      category: "Donation",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Your Donation for Sri Krishna Temple was Successful. Thank you for donating with Daiv.",
      buttonText: "View Deatils",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Anjaneya Temple",
      category: "Donation",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Your Donation for Anjaneya Temple was Successful. Thank you for donating with Daiv.",
      buttonText: "Download  your Donation Certificate here",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Mahalamxi Temple",
      category: "Donation",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Your Donation for Sri Krishna Temple was Successful. Thank you for donating with Daiv.",
      buttonText: "View Deatils",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "30% OFF on Seva",
      category: "Offers",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "30% Off on Maha Anadhanam at Marudhamalai Temple, Coimbatore",
      buttonText: "Book Seva",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "25% OFF on Lord Ganesh Bronze Idol",
      category: "Offers",
      timestamp: "12:30 PM, 13-Dec-2024",
      buttonText: "Book Seva",
      description: "",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "30% OFF on Seva",
      category: "Offers", // Type is added for each item
      timestamp: "12:30 PM, 13-Dec-2024",
      description: "30% Off on Maha Anadhanam at Marudhamalai",
      buttonText: "Book Seva",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Order",
      category: "Orders",
      timestamp: "12:30 PM, 13-Dec-2024",
      description: "Your order for Lord Shiva Idol has been cancelled",
      buttonText: "View Details",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Order",
      category: "Orders",
      timestamp: "12:30 PM, 13-Dec-2024",
      description: "Your order for Sai Baba Silver Idol has been dispatched",
      buttonText: "View Details",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Order",
      category: "Orders",
      timestamp: "12:30 PM, 09-Dec-2024",
      description: "Your order for Lord Ganesh Idol has been Delivery",
      buttonText: "View Details",
      imagePath: "",
      onPressed: () {},
    ),
    NotificationItem(
      title: "Order",
      category: "Orders",
      timestamp: "12:30 PM, 13-Dec-2024",
      description: "Your order for Ganesh Home Puja Kit is out for Delivery",
      buttonText: "View Details",
      imagePath: "",
      onPressed: () {},
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final categories = [
      'All',
      'Seva',
      'Prasad',
      'Donation',
      'Offers',
      'Orders'
    ];
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    final filteredNotifications = selectedType == 'All'
        ? notifications
        : notifications.where((item) => item.category == selectedType).toList();

    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Notifications'),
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
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories.map((category) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedType = category;
                          });
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                          child: selectedType == category
                              ? Container(
                                  decoration: BoxDecoration(
                                    color: Colors
                                        .grey.shade300, // Background color
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 16),
                                    child: Center(
                                      child: TextWidget(
                                        textContent: category,
                                        tStyle: style.regular14!.copyWith(
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : Container(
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
                                        child: TextWidget(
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
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    itemCount: filteredNotifications.length,
                    itemBuilder: (context, index) {
                      final item = filteredNotifications[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: NotificationCardS(
                          title: item.title,
                          timestamp: item.timestamp,
                          description: item.description,
                          buttonText: item.buttonText,
                          imagePath: item.imagePath,
                          onPressed: item.onPressed,
                        ),
                      );
                    },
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
