import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

import '../widgets/new_details_widget.dart';

class NewDetailsScreen extends StatelessWidget {
  const NewDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(
            title: 'Enter Details'
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: NewDetailsWidget(),

        ),
    );
  }
}
