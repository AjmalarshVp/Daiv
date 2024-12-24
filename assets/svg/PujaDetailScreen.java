import 'package:daiv/pujari_screen/presentation/widgets/textfield_widget.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';

import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_button.dart';

import '../arguments/puja_details_args.dart';
import '../widgets/calender_field_widget.dart';
import '../widgets/puja_details_widget.dart';

class PujaDetailScreen extends StatefulWidget {
  const PujaDetailScreen({required this.args, super.key});

  final PoojadetailArgs args;

  @override
  _ProductDetailScreenState createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<PujaDetailScreen> {
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final List<String> imageUrls = [
      AssetsPath.details_image1,
      AssetsPath.details_image1,
      AssetsPath.details_image1,
      AssetsPath.details_image1,
    ];

    final List<Map<String, dynamic>> fields = [
      {
        'text': 'Select Religion',
        'hinttext':'Religion',
        'dropdownItems': ['Brahman', 'Kshatriya', 'Vaishya', 'Shudra','Dalits'],
      },
      {
        'text': 'Select State',
        'hinttext':'State',
        'dropdownItems': ['Karnataka','Maharashtra', 'Tamil Nadu', 'Kerala', 'Odisha','West Bengal'],
      },
      {
        'text': 'Online/Offline',
        'hinttext':'Online/Offline',
        'dropdownItems': ['online','offline'],
      },
    ];

    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.pujaType,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // PujaDetailsWidget with imageUrls and imagePath
                PujaDetailsWidget(
                  imageUrls: imageUrls,
                  categoryText: widget.args.pujaType,
                  imagePath: widget.args.imagePath,
                  description:
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut',
                ),
                SizedBox(height: 20),
                const CalendarTimePickerWidget(),

                // Fields for dropdown selection
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: fields.length,
                  itemBuilder: (context, index) {
                    return TextfieldWidget(
                      text: fields[index]['text'],
                      dropdownItems: fields[index]['dropdownItems'],
                      hintText: fields[index]['hinttext'], // Pass dynamic dropdown items
                    );
                  },
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 4);
                  },
                ),
                SizedBox(height: 16.0),

                // Button to select Pujari
                CommonElevatedButton(
                  onPressed: () {},
                  label: 'Select Pujari', // Example button text
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
