import 'package:daiv/module/community_screen/domain/community_repository_impl.dart';
import 'package:daiv/module/community_screen/presentation/bloc/community_bloc.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/explore_temple_data_with_all_item_model.dart'
    as temple;
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/data/temple_with_donations_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/screens/dummy_temple/d_temple_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_details_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/temple_widgets.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../../utils/common_widgets/custom_text_widget.dart';
import 'image_scroller.dart';

class SingleDExploreTempleScreen extends StatefulWidget {
  const SingleDExploreTempleScreen({super.key, required this.temple});

  final TempleDetails temple;

  @override
  State<SingleDExploreTempleScreen> createState() =>
      _SingleDExploreTempleScreenState();
}

class _SingleDExploreTempleScreenState
    extends State<SingleDExploreTempleScreen> {
  @override
  void initState() {
    super.initState();
  }

  void showBottomSheet(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    textContent: appLocalization.contactUs,
                    tStyle: style.bold18!.copyWith(
                      color: Colors.black,
                    ),
                  ),
                  CustomSvgIcons(
                    icon: SvgIcons.cross,
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
              16.hGap,
              Container(
                width: 327.w,
                height: 136.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x29000000),
                      offset: Offset(0, 8),
                      blurRadius: 24,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          CustomSvgIcons(
                            icon: SvgIcons.mail_icon,
                            height: 24.h,
                            width: 24.w,
                          ),
                          8.wGap,
                          GestureDetector(
                            onTap: () => _openApp(mail: 'support@daiv.co.in'),
                            child: TextWidget(
                              textContent: 'support@daiv.co.in',
                              tStyle: style.bold12!.copyWith(
                                color: Color(0xFFA06329),
                                decoration: TextDecoration.underline,
                                decorationColor: Color(0xFFA06329),
                              ),
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              Clipboard.setData(
                                  ClipboardData(text: 'support@daiv.co.in'));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Email copied to clipboard!')),
                              );
                              Navigator.pop(context);
                            },
                            child: CustomSvgIcons(
                              icon: SvgIcons.copy_icon,
                              height: 24.h,
                              width: 24.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          CustomSvgIcons(
                            icon: SvgIcons.call_icon,
                            height: 24.h,
                            width: 24.w,
                          ),
                          8.wGap,
                          GestureDetector(
                            onTap: () => _openApp(number: '8951264763'),
                            child: TextWidget(
                              textContent: '+91 8951264763',
                              tStyle: style.bold12!.copyWith(
                                color: Color(0xFFA06329),
                                decoration: TextDecoration.underline,
                                decorationColor: Color(0xFFA06329),
                              ),
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              Clipboard.setData(
                                  ClipboardData(text: '+91 8951264763'));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                  appLocalization.textCopiedToClipboard,
                                )),
                              );
                              Navigator.pop(context);
                            },
                            child: CustomSvgIcons(
                              icon: SvgIcons.copy_icon,
                              height: 24.h,
                              width: 24.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  // void _launchURL(String url) async {
  //   // if (await canLaunchUrl(Uri.parse(url))) {
  //     await launchUrl(Uri.parse(url));
  //   // } else {
  //   //   throw 'Could not launch $url';
  //   // }
  // }

  // Future<void> _launchURL(String url) async {
  //    final url = url;
  //   var uri = Uri.parse(url);
  //   if (await canLaunchUrl(url)) {
  //     await launchUrl(url);
  //   } else {
  //     throw 'Could not launch $url';
  //   }}
  _openApp({String? mail, String? number}) async {
    // Android and iOS
    String uri = '';
    if (mail != null) {
      uri = 'mailto:$mail?subject=Request For Seva';
    } else if (number != null) {
      uri = 'tel:$number';
    }
    if (await canLaunchUrl(Uri.parse(uri))) {
      await launchUrl(Uri.parse(uri));
    } else {
      throw 'Could not launch $uri';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.temple.name ?? '',
        searchIcon: true,
        notificationIcon: true,
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(
          children: [
            TempleDImage(
              templeImages: widget.temple.images,
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.temple.name ?? '',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextWidget(
                    textContent: appLocalization.location,
                    tStyle: style.bold12!.copyWith(
                      color: Colors.black,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const SizedBox(height: 8),                  Text(
                    widget.temple.nameOfTheMandir ?? '',
                    style: Theme.of(context)
                        .extension<TextStyleThemeExtension>()
                        ?.regular14!,
                    // overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  TextWidget(

                    textContent: appLocalization.aboutTemple,

                    // textContent: "About Temple",
                    tStyle: style.bold12!.copyWith(
                      color: Colors.black,
                      decoration: TextDecoration.underline,

                    ),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    widget.temple.desc ?? '',
                    // overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .extension<TextStyleThemeExtension>()
                        ?.regular14!,
                  ),
                  const SizedBox(height: 08),
              TextWidget(
                textContent: appLocalization.timings,
                tStyle: style.bold12!.copyWith(
                  color: Colors.black,
                  decoration: TextDecoration.underline,

                ),
              ),
                  const SizedBox(height: 08),

                  // Text(
                  //   widget.temple.mandirTimings ?? '',
                  //   // overflow: TextOverflow.ellipsis,
                  //   style: Theme.of(context)
                  //       .extension<TextStyleThemeExtension>()
                  //       ?.regular14!,
                  // ),



                  Text(
                    widget.temple.mandirTimings?.replaceAll(r',', '\n') ?? '',
                    style: Theme.of(context)
                        .extension<TextStyleThemeExtension>()
                        ?.regular14!,
                  ),

                  if (widget.temple.mandirWebsite != null && widget.temple.mandirWebsite!.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        TextWidget(
                          textContent: appLocalization.website,
                          tStyle: style.bold12!.copyWith(
                            color: Colors.black,
                            decoration: TextDecoration.underline,

                          ),
                        ),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () async {
                            final String website = widget.temple.mandirWebsite!;
                            final Uri? url = Uri.tryParse(website.startsWith('http') ? website : 'https://$website');
                            if (url != null && await canLaunchUrl(url)) {
                              await launchUrl(url, mode: LaunchMode.externalApplication);
                            } else {
                              print('Could not launch $url');
                            }
                          },
                          child:Text(
                            widget.temple.mandirWebsite!,
                            style: Theme.of(context)
                                .extension<TextStyleThemeExtension>()
                                ?.regular14Red
                                ?.copyWith(color: Colors.blue), // Override the color
                          ),

                        ),
                      ],
                    ),


                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      )
          // },
          ),
    );
  }
}
