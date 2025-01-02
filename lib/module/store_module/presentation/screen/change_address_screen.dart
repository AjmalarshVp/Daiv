import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';

import '../../../store/address/presentation/widgets/added_address_widget.dart';
import '../../../store/address/presentation/widgets/change_address_widget.dart';

class ChangeAddressScreen extends StatelessWidget {
  const ChangeAddressScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> addresses = [
      {
        'name': 'Ashwika',
        'addressLine1': 'H.no 22/8 KGB Layout, BTM',
        'addressLine2': 'Bengaluru-560089',
        'mobno': '9898989898'
      },
      {
        'name': 'John Doe',
        'addressLine1': 'H.no 12/5 XYZ Road, Koramangala',
        'addressLine2': 'Bengaluru-560089',
        'mobno': '9898989898'
      },
      {
        'name': 'John Doe',
        'addressLine1': 'H.no 12/5 XYZ Road, Koramangala',
        'addressLine2': 'Bengaluru-560089',
        'mobno': '9898989898'
      },
    ];

    return CustomScaffold(
      appBar: CustomAppBar(title: 'Address'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ChangeAddressWidget(),
                const SizedBox(height: 20),
                ...addresses.map(
                  (address) => AddedAddressWidget(
                    name: address['name']!,
                    addressLine1: address['addressLine1']!,
                    addressLine2: address['addressLine2']!,
                    mobno: address['mobno']!,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
