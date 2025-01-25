import 'package:daiv/module/notification_all/domain/notification_repo_impl.dart';
import 'package:daiv/module/notification_all/presentation/bloc/notification_bloc.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/assets_path.dart';
import '../widgets/coming_soon.dart';
import '../widgets/notification_card.dart';

class NotificationItem {
  final String title;
  final String timestamp;
  final String description;
  final String buttonText;
  final String imagePath;
  final VoidCallback onPressed;
  final String category;
  final String state;
  final bool showTopRightIcon;
  final String? iconText;

  NotificationItem({
    required this.title,
    required this.timestamp,
    required this.description,
    required this.buttonText,
    required this.imagePath,
    required this.onPressed,
    required this.category,
    required this.state,
    this.showTopRightIcon = false,
    this.iconText,
  });
}

class NotificationAll extends StatefulWidget {
  const NotificationAll({super.key});

  @override
  NotificationAllState createState() => NotificationAllState();
}

class NotificationAllState extends State<NotificationAll> {
  late NotificationBloc _bloc;
  String selectedType = 'All';

  final List<NotificationItem> notifications = [
    NotificationItem(
      title: "Welcome to Daiv!",
      category: " ",
      timestamp: "9:45 AM  |  16 Oct 2024",
      buttonText: " ",
      description:
          "Glad to have you! 🪔 Dive into devotion with Seva booking, Prasad delivery, Donations, and more!",
      imagePath: '',
      onPressed: () {},
      state: '',
    ),
    NotificationItem(
      title: "Donation Payment Confirmation",
      category: "All",
      timestamp: "9:45 AM  |  16 Oct 2024",
      buttonText: "View Details",
      description:
          "Your donation of ₹2000 for Anna Danam at Meenashi Amman Temple, Coimbatore is successful.",
      imagePath: '',
      onPressed: () {},
      state: 'New',
    ),
    NotificationItem(
      title: "New Like!",
      category: "General",
      timestamp: "9:45 AM  |  22 Oct 2024",
      description: "Your clip is touching hearts! It has received xyz likes!",
      buttonText: "See the clip",
      imagePath: "",
      onPressed: () {},
      state: 'New',
    ),
    NotificationItem(
      title: "Pujari Booked",
      category: "All",
      timestamp: "9:45 AM  |  1 Oct 2024",
      buttonText: "View Details",
      description:
          "Your booking of pujari Kishan Ji for Bhaglamukhi Pooja Havan is successfully placed and scheduled on 7th October, 05:00 AM",
      imagePath: "",
      onPressed: () {},
      state: 'New',
      showTopRightIcon: true,
      iconText: "Online",
    ),
    NotificationItem(
      title: "Time is ticking!",
      category: "General",
      timestamp: "10:45 AM  |  22 Oct 2024",
      description:
          "Less than 60 minutes left to play ‘Bhagya Chakra’ 🎡 and unlock divine blessings today.",
      buttonText: "Spin Now",
      imagePath: "",
      onPressed: () {},
      state: 'New',
    ),
    NotificationItem(
      title: "Pujari Out for Puja",
      category: "All",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Your booking of pujari Kishan Ji for Bhaglamukhi Pooja Havan is Out for Puja.",
      buttonText: "View Details",
      imagePath: "",
      onPressed: () {},
      state: 'Past',
      showTopRightIcon: true,
      iconText: "Offline",
    ),
    NotificationItem(
      title: "Reported!",
      category: "General",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Your clip received xyz reports. Review its content to ensure it aligns with Terms and Conditions.",
      buttonText: "See the Clip",
      imagePath: "",
      onPressed: () {},
      state: 'Past',
    ),
    NotificationItem(
      title: "Order Placed",
      category: "All",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Your order for Ganesh Puja Kit is successfully placed and arriving on or before 7th October ",
      buttonText: "Trcak Order",
      imagePath: "",
      onPressed: () {},
      state: 'Past',
    ),
    NotificationItem(
      title: "Order Delivered",
      category: "All",
      timestamp: "12:30 PM, 13-Dec-2024",
      description: "Your order for Ganesh Puja Kit is successfully delivered.",
      buttonText: "View Deatils",
      imagePath: "",
      onPressed: () {},
      state: 'Past',
    ),
    NotificationItem(
      title: "Time is ticking!",
      category: "General",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Quiz time is almost over! 🎓 Answer now to earn rewards and blessings before the clock strikes midnight.",
      buttonText: "Play Now",
      imagePath: "",
      onPressed: () {},
      state: 'Past',
    ),
    NotificationItem(
      title: "Seva Started",
      category: "Donation",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Your Abhisekam Seva for today is started at Meenashi Amman Temple, Coimbatore",
      buttonText: "View Deatils",
      imagePath: "",
      onPressed: () {},
      state: 'Past',
    ),
    NotificationItem(
      title: "Seva Completed",
      category: "All",
      timestamp: "12:30 PM, 13-Dec-2024",
      description:
          "Your Abhisekam Seva for today is completed at Meenashi Amman Temple, Coimbatore",
      buttonText: "View Resources",
      imagePath: "",
      onPressed: () {},
      state: 'Past',
    ),
  ];
  final List<String> categories = [
    'All',
    'Orders',
    'General',
  ];

  @override
  void initState() {
    _bloc = NotificationBloc(NotificationRepoImpl())..add(GetNotification());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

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
            child: BlocProvider(
              create: (context) => _bloc,
              child: Column(
                children: [
                  SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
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
                            padding:
                                const EdgeInsets.symmetric(horizontal: 2.0),
                            child: selectedType == category
                                ? Container(
                                    height: 44,
                                    width: 103,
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
                                          tStyle: style.bold14!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : CustomPaint(
                                    // painter: GradientBorderPainter(),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2),
                                      child: Container(
                                        height: 44,
                                        width: 103,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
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
                  // Expanded(
                  //   child: ListView.builder(
                  //     itemCount: filteredNotifications.length,
                  //     itemBuilder: (context, index) {
                  //       final item = filteredNotifications[index];
                  //       return Padding(
                  //         padding: const EdgeInsets.symmetric(vertical: 8.0),
                  //         child: NotificationCardS(
                  //           title: item.title,
                  //           timestamp: item.timestamp,
                  //           description: item.description,
                  //           buttonText: item.buttonText,
                  //           imagePath: item.imagePath,
                  //           onPressed: item.onPressed,
                  //         ),
                  //       );
                  //     },
                  //   ),
                  // ),

                  Expanded(
                    child: ListView(
                      children: [
                        8.hGap,
                        if (selectedType == 'Orders') const ComingSoon(),
                        BlocBuilder<NotificationBloc, NotificationState>(
                            builder: (context, state) {
                          if (state is AllNotificationState) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (state.data.today.isNotEmpty) ...[
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                      'New',
                                      style: theme.textTheme.titleLarge,
                                    ),
                                  ),
                                  8.hGap,
                                  ...List.generate(state.data.today.length,
                                      (index) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0),
                                      child: NotificationCardS(
                                        title: state.data.today[index].title,
                                        timestamp:
                                            state.data.today[index].sentAt,
                                        description:
                                            state.data.today[index].message,
                                        buttonText: state
                                            .data.today[index].buttonContent,
                                        imagePath: '',
                                        onPressed: () {
                                          context.push(
                                              state.data.today[index].path);
                                        },
                                        showTopRightIcon: false,
                                      ),
                                    );
                                  })
                                ],
                                if (state.data.allMessages.isNotEmpty) ...[
                                  16.hGap,
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Text(
                                      'Past',
                                      style: theme.textTheme.titleLarge,
                                    ),
                                  ),
                                  8.hGap,
                                  ...List.generate(
                                      state.data.allMessages.length, (index) {
                                    print(
                                        'object----$index-----${state.data.allMessages.length}');
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0),
                                      child: NotificationCardS(
                                        title:
                                            state.data.allMessages[index].title,
                                        timestamp: state
                                            .data.allMessages[index].sentAt,
                                        description: state
                                            .data.allMessages[index].message,
                                        buttonText: state.data
                                            .allMessages[index].buttonContent,
                                        imagePath: '',
                                        onPressed: () {
                                          context.push(state
                                              .data.allMessages[index].path);
                                        },
                                        showTopRightIcon: false,
                                      ),
                                    );
                                  })
                                ],
                              ],
                            );
                          } else {
                            return const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('No notification'),
                              ],
                            );
                          }
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
