import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/notification_all/domain/notification_repo_impl.dart';
import 'package:daiv/module/notification_all/presentation/bloc/notification_bloc.dart';
import 'package:daiv/module/notification_all/presentation/widgets/coming_soon.dart';
import 'package:daiv/module/notification_all/presentation/widgets/notification_card.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

class NotificationAllState extends State<NotificationAll>
    with SingleTickerProviderStateMixin {
  late TabController _controller;

  late NotificationBloc _bloc;
  String selectedType = 'All';

  final List<String> categories = [
    'All',
    'Orders',
    'General',
  ];

  @override
  void initState() {
    _controller = TabController(length: 3, vsync: this);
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
                  TabBar(
                    dividerColor: Colors.transparent,
                    labelStyle: theme
                        .extension<TextStyleThemeExtension>()!
                        .bold14!
                        .copyWith(
                          color: Colors.black,
                        ),
                    unselectedLabelStyle: theme
                        .extension<TextStyleThemeExtension>()!
                        .bold14!
                        .copyWith(
                          color: const Color(0xff8D8E9F),
                        ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color(0xffD0CBBD),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    controller: _controller,
                    onTap: (index) {
                      if (index == 0) {
                        _bloc.add(GetNotification(type: ''));
                      } else if (index == 1) {
                      } else {
                        _bloc.add(GetNotification(type: 'GENERAL'));
                      }
                    },
                    tabs: const [
                      Tab(
                        text: 'All',
                      ),
                      Tab(
                        text: 'Orders',
                      ),
                      Tab(
                        text: 'General',
                      )
                    ],
                  ),
                  10.hGap,
                  Expanded(
                    child: TabBarView(
                      controller: _controller,
                      children: [
                        BlocBuilder<NotificationBloc, NotificationState>(
                            builder: (context, state) {
                          if (state is AllNotificationState) {
                            return SingleChildScrollView(
                              child: Column(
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
                                          path: state.data.today[index].path,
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
                                          path: state
                                              .data.allMessages[index].path,
                                          showTopRightIcon: false,
                                        ),
                                      );
                                    })
                                  ],
                                ],
                              ),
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
                        const Column(
                          children: [
                            ComingSoon(),
                          ],
                        ),
                        BlocBuilder<NotificationBloc, NotificationState>(
                            builder: (context, state) {
                          if (state is AllNotificationState) {
                            return SingleChildScrollView(
                              child: Column(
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
                                          path: state.data.today[index].path,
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
                                          path: state
                                              .data.allMessages[index].path,
                                          showTopRightIcon: false,
                                        ),
                                      );
                                    })
                                  ],
                                ],
                              ),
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
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
