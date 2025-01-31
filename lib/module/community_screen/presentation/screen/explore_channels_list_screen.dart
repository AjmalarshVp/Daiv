import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../widget/explore_list_widget.dart';
import 'package:daiv/module/community_screen/data/community_temple_model.dart';
import 'package:daiv/module/community_screen/presentation/widget/explore_list_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';

class ExploreListScreen extends StatefulWidget {
  final List<Content> data;

  const ExploreListScreen({super.key, required this.data});

  @override
  _ExploreListScreenState createState() => _ExploreListScreenState();
}

class _ExploreListScreenState extends State<ExploreListScreen> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        backGroundColor: Colors.white,
        title: 'Community',
        searchIcon: true,
        notificationIcon: true,
      ),
      body: BlocProvider(
        create: (context) => CommunityBloc(CommunityRepositoryImpl()),
        child: ExploreChannelsListwidget(
          data: widget.data,
        ),
      ),
    );
  }
}
