import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class DonationsCertificateScreen extends StatefulWidget {
  const DonationsCertificateScreen({super.key});

  @override
  State<DonationsCertificateScreen> createState() =>
      _DonationsCertificateScreenState();
}

class _DonationsCertificateScreenState
    extends State<DonationsCertificateScreen> {
  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      appBar: CustomAppBar(
        title: appLocalization.donation,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Image.asset(
            //   AssetsPath.signUpCover,
            //   fit: BoxFit.cover,
            //   width: double.maxFinite,
            //   height: size.height,
            // ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                children: [
                  DonationDetailWidget(
                    style: style,
                    theme: theme,
                    templeImage:
                        'https://thumbs.dreamstime.com/b/shweta-varahaswamy-temple-outside-mysore-palace-mysore-shweta-varahaswamy-temple-outside-mysore-palace-mysore-karnataka-india-228108753.jpg',
                    templeName: 'Brahadeeshwara Temple',
                    occasion: 'Dinesh-Gua Daan',
                    date: '09/02/2018',
                    amount: '1001',
                    onDownloadTap: () {
                      print('on download');
                    },
                  ),
                  15.hGap,
                  DonationDetailWidget(
                    style: style,
                    theme: theme,
                    templeImage:
                        'https://images.wallpapershq.com/wallpapers/5862/wallpaper_5862_2160x3840.jpg',
                    templeName: 'Meenakshi Temple',
                    occasion: 'Rishi-Temple renovation',
                    date: '09/02/2018',
                    amount: '500',
                    onDownloadTap: () {
                      print('on download');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DonationDetailWidget extends StatelessWidget {
  const DonationDetailWidget({
    super.key,
    required this.style,
    required this.theme,
    required this.templeName,
    required this.occasion,
    required this.date,
    required this.amount,
    required this.onDownloadTap,
    required this.templeImage,
  });

  final TextStyleThemeExtension style;
  final ThemeData theme;
  final String templeName;
  final String occasion;
  final String date;
  final String amount;
  final String templeImage;
  final VoidCallback onDownloadTap;

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.network(
            templeImage,
            height: 100,
            width: 95,
            fit: BoxFit.cover,
          ),
        ),
        5.wGap,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              templeName,
              style: style.bold16,
            ),
            5.hGap,
            Text(
              occasion,
              style: style.regular11Gray,
            ),
            10.hGap,
            Text(
              date,
              style: style.regular11Gray,
            ),
            10.hGap,
            GestureDetector(
              onTap: onDownloadTap,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    amount,
                    style: style.bold16,
                  ),
                  70.wGap,
                  Text(
                    // 'Download Certificate',
                    appLocalization.downloadCertificate,
                    style: style.regular14?.copyWith(
                      color: theme.primaryColor,
                      decorationColor: theme.primaryColor,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
