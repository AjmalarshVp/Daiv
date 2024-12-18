import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:daiv/utils/constants/assets_path.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(title: 'Privacy Policy'),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AssetsPath.bg),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 24.0),
                  Text(
                    '''We value your privacy and are committed to protecting your personal information. This Privacy Policy explains how we collect, use, and protect your data when you use this application.

We collect personal information such as your name, contact details, and other data that you provide during the registration or use of the app. We use this information to enhance your user experience and provide you with relevant content and features.

We will not share your personal information with third parties without your consent, except as required by law. We implement appropriate security measures to safeguard your data and ensure its confidentiality.

By using this app, you consent to the collection and use of your personal data as outlined in this Privacy Policy. If you do not agree with this policy, please discontinue use of the application immediately.''',
                    style: TextStyle(fontSize: 16.0, color: Color(0xFF8D8E9F)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
