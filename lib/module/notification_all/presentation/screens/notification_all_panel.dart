import 'package:daiv/module/notification_all/domain/notification_repo_impl.dart';
import 'package:daiv/module/notification_all/presentation/bloc/notification_bloc.dart';
import 'package:daiv/utils/constants/routes_name.dart';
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

  final List<String> categories = [
    'All',
    'Orders',
    'General',
  ];

  @override
  void initState() {
    _bloc = NotificationBloc(NotificationRepoImpl())
      ..add(GetNotification(type: ''));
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
                            if (category == categories[0]) {
                              _bloc.add(GetNotification(type: ''));
                            } else if (category == categories[1]) {
//
                            } else if (category == categories[2]) {
                              _bloc.add(GetNotification(type: 'GENERAL'));
                            }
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
                        if (selectedType != 'Orders')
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
                                            if (state.data.today[index].path ==
                                                Routes.astroLandingScreen) {
                                              context.go(Routes.mainTab,
                                                  extra: 1);
                                            } else if (state
                                                    .data.today[index].path ==
                                                '/reelsLandingPage') {
                                              context.go(Routes.mainTab,
                                                  extra: 2);
                                            } else if (state
                                                    .data.today[index].path ==
                                                '/homeScreen') {
                                              context.go(Routes.mainTab);
                                            }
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
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 8.0),
                                        child: NotificationCardS(
                                          title: state
                                              .data.allMessages[index].title,
                                          timestamp: state
                                              .data.allMessages[index].sentAt,
                                          description: state
                                              .data.allMessages[index].message,
                                          buttonText: state.data
                                              .allMessages[index].buttonContent,
                                          imagePath: '',
                                          onPressed: () {
                                            if (state.data.allMessages[index]
                                                    .path ==
                                                Routes.astroLandingScreen) {
                                              context.go(Routes.mainTab,
                                                  extra: 1);
                                            } else if (state.data
                                                    .allMessages[index].path ==
                                                '/reelsLandingPage') {
                                              context.go(Routes.mainTab,
                                                  extra: 2);
                                            } else if (state.data
                                                    .allMessages[index].path ==
                                                '/homeScreen') {
                                              context.go(Routes.mainTab);
                                            }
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
