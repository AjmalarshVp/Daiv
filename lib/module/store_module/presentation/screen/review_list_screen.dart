import 'package:daiv/module/store_module/presentation/screen/write_review_screen.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/constants/routes_name.dart';
import '../widget/review_widget.dart';

class ReviewScreen extends StatefulWidget {
  @override
  _ReviewScreenState createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  List<Map<String, dynamic>> reviews = [
    {
      'user': 'Manoj Sharma',
      'date': '11/10/2024',
      'review': 'The Puja Kit is really nice and affordable. They also sent which has all the steps of Ganesh Pooja',
      'rating': 2,
      'image': 'https://via.placeholder.com/343x258.png?text=Image+3',
    },
    {
      'user': 'Jane Smith',
      'review': 'Very useful and affordable.',
      'date': '12/10/2022',
      'rating': 3,
      'image': AssetsPath.man,
    },
    {
      'user': 'Emily Johnson',
      'review': 'Good quality, but a bit expensive.',
      'date': '12/10/2022',
      'rating': 4,
      'image': AssetsPath.coconut
    },
    {
      'user': 'Michael Brown',
      'review': 'Not what I expected, returned it.',
      'date': '12/10/2022',
      'rating': 4,
      'image': AssetsPath.coconut,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Reviews',
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: reviews.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: ReviewWidget(
                    reviewText: reviews[index]['review']!,
                    reviewerName: reviews[index]['user']!,
                    reviewDate: reviews[index]['date']!,
                    rating: reviews[index]['rating']!,
                    revieweimage: reviews[index]['review']!,
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CommonElevatedButton(
              onPressed: () {
                context.push(Routes.WriteReview,
                );
              },
              label: 'Write a Review',
            ),
          ),
        ],
      ),
    );
  }
}