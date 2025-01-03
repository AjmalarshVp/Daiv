import 'package:flutter/material.dart';

import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../book_screen/data/book_category_model.dart';
import '../widget/explore_list_widget.dart';

class ExploreListScreen extends StatefulWidget {
  final  List<Content> data;

  const ExploreListScreen({super.key, required this.data});
  @override
  _ExploreListScreenState createState() => _ExploreListScreenState();
}

class _ExploreListScreenState extends State<ExploreListScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Community',
      ),
      body:  const ExploreChannelsListwidget( data: [],),
    );
  }
}