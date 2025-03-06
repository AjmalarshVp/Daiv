import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

class TermsAndConditions extends StatelessWidget {
  TermsAndConditions({super.key});

  final pdfController = PdfControllerPinch(
    document: PdfDocument.openAsset('assets/pdf/terms_conditions.pdf'),
  );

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
            // decoration: const BoxDecoration(
            //   image: DecorationImage(
            //     image: AssetImage(AssetsPath.bg),
            //     fit: BoxFit.cover,
            //   ),
            // ),
          ),
          PdfViewPinch(
            controller: pdfController,
          )
        ],
      ),
    );
  }
}
