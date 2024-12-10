import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:daiv/utils/constants/assets_path.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(title: 'Terms & Conditions'),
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
                    '''By accessing and using this application, you agree to comply with and be bound by the following terms and conditions. The content provided within this app is for general informational purposes only and may be subject to change without prior notice. You acknowledge that you are responsible for maintaining the confidentiality of your account information and any activities that occur under your account.

We reserve the right to modify or discontinue the services at any time without liability. This app may contain links to third-party websites, and we are not responsible for the content or practices of those sites. By using this application, you agree to indemnify and hold harmless the developers from any claims, damages, or losses arising from your use of this app.

These terms are governed by the laws of the jurisdiction in which the app is operated. If you do not agree to these terms, you must discontinue use of the application immediately.''',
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
