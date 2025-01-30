import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/presentation/widget/explore_list_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';

class ExploreListScreen extends StatefulWidget {
  final List<Content> data;

  const ExploreListScreen({super.key, required this.data});

  @override
  ExploreListScreenState createState() => ExploreListScreenState();
}

class ExploreListScreenState extends State<ExploreListScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        backGroundColor: Colors.white,
        title: 'Community',
        searchIcon: true,
        notificationIcon: true,
      ),
      body: ExploreChannelsListWidget(
        data: widget.data,
      ),
    );
  }
}
