import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/seva/presentation/widgets/border_gradient_button.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../home_screen/presentation/widgets/create_temple.dart';

class SevaSeeMoreScreen extends StatelessWidget {
  const SevaSeeMoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: "Temple Details"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section
            const Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(
                      'https://media.istockphoto.com/id/516984446/photo/varanasi-burning-grounds-at-night.jpg?s=1024x1024&w=is&k=20&c=ZM0r_bfED-_NSK8aWXFpD5S4na2CPrzFghdTwN1hW58=',
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Meenakshi Amanan',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '12,325 Members',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Description Section
            const Text(
              'History of the temple',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Isha Foundation is a nonprofit organization founded by Sadhguru Jaggi Vasudev. It focuses on spiritual growth, environmental initiatives, and community service. The foundation offers yoga programs like Inner Engineering and conducts large-scale projects such as Rally for Rivers and Cauvery Calling to address ecological and social issues, promoting holistic well-being worldwide.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 16),

            // History Section
            const Text(
              'Signification of the Deity',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Isha Foundation, founded in 1992 by Sadhguru Jaggi Vasudev in Coimbatore, India, began as an organization promoting yoga, meditation, and inner well-being. Initially focusing on programs like Inner Engineering, which integrates ancient yogic practices with modern needs, Isha quickly gained popularity. Over time, it expanded its scope to address critical ecological and social challenges. Landmark initiatives include Rally for Rivers, an awareness campaign on river conservation, and Cauvery Calling, aimed at revitalizing the Cauvery River through large-scale tree planting. With a vision of creating global well-being, Isha Foundation now influences millions worldwide, offering diverse programs and community projects.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 16),
            const Text(
              'Mythology',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Isha Foundation, founded in 1992 by Sadhguru Jaggi Vasudev in Coimbatore, India, began as an organization promoting yoga, meditation, and inner well-being. Initially focusing on programs like Inner Engineering, which integrates ancient yogic practices with modern needs, Isha quickly gained popularity.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
             SizedBox(height: 16),
             Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    // 'Media',
                    appLocalization.mesevadia,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  FilterDropdown()
                ],
              ),
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 9,
              // Number of images
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://t3.ftcdn.net/jpg/06/18/51/68/360_F_618516899_5MTPaCA96bARDcFysmB2XZYfzuOiJrtx.jpg', // Replace with actual URL
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                width: MediaQuery.of(context).size.width - 40,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF000000).withOpacity(0.14),
                        blurRadius: 3,
                        spreadRadius: 1,
                        offset: const Offset(0, 5),
                      ),
                    ]),
                child: Text(
                  "Subscribe Channel",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            20.hGap,
          ],
        ),
      ),
    );
  }
}

class FilterDropdown extends StatefulWidget {
  const FilterDropdown({super.key});

  @override
  State<FilterDropdown> createState() => _FilterDropdownState();
}

class _FilterDropdownState extends State<FilterDropdown> {
  String dropdownValue = 'None';
  final List<String> filterOptions = [
    'None',
    'Temple',
    'Deity',
    'Seva',
    'Donation',
    'Prasadam',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.transparent.withOpacity(0.3),
              spreadRadius: 4,
              blurRadius: 10,
              offset: const Offset(0, 3),
            )
          ]),
      child: SizedBox(
        height: 40,
        child: UnicornOutlineButton(
          strokeWidth: 2,
          radius: 10,
          gradient: const LinearGradient(colors: [
            //
            Color(0xffF2CF66),
            Color(0xffFFEAAE),
            Color(0xffCD9738)
          ]),
          onPressed: () {},
          child: Padding(
            padding: const EdgeInsets.only(top: 5, left: 10),
            child: SizedBox(
              height: 120,
              width: 100,
              child: DropdownButton<String>(
                value: dropdownValue,
                isExpanded: true,
                underline: const SizedBox(),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.black54),
                style: const TextStyle(color: Colors.black87, fontSize: 16),
                dropdownColor: Colors.white,
                items:
                    filterOptions.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    dropdownValue = newValue!;
                  });
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
