import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/custom_colors.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  final ValueNotifier<String> selectedIssue = ValueNotifier<String>('');
  final TextEditingController _editingController = TextEditingController();

  final List<String> issue = [
    'Incorrect Items Received',
    'Delayed Shipment',
    'Other',
  ];
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(
        title: 'Report an issue',
      ),
      body: Container(
        decoration: const BoxDecoration(
          // image: DecorationImage(
          //   image: AssetImage(
          //     AssetsPath.bg,
          //   ),
          //   fit: BoxFit.fill,
          // ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextWidget(
                  textContent: 'Please select a reason',
                  tStyle: style.bold16!.copyWith(
                    color: Colors.black,
                  ),
                ),
                24.hGap,
                ValueListenableBuilder(
                  valueListenable: selectedIssue,
                  builder: (context, value, child) {
                    return SizedBox(
                      height: ((issue.length * 38.h) < 590.h)
                          ? issue.length * 38.h
                          : 510.h,
                      child: ListView.separated(
                        itemCount: issue.length,
                        itemBuilder: (context, index) {
                          final item = issue[index];
                          return GestureDetector(
                            onTap: () {
                              selectedIssue.value = issue[index];
                            },
                            child: Row(
                              children: [
                                Container(
                                  height: 16.h,
                                  width: 16.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: value == item
                                          ? theme
                                              .extension<CustomColors>()!
                                              .orangeColors
                                              .primary!
                                          : const Color(0xff1D1D27),
                                    ),
                                  ),
                                  child: value == item
                                      ? Container(
                                          margin: const EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: theme
                                                .extension<CustomColors>()!
                                                .orangeColors
                                                .primary!,
                                          ),
                                        )
                                      : null,
                                ),
                                8.wGap,
                                TextWidget(
                                  textContent: item,
                                  tStyle: theme
                                      .extension<TextStyleThemeExtension>()!
                                      .semiBold14!
                                      .copyWith(color: Colors.black),
                                ),
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return 22.hGap;
                        },
                      ),
                    );
                  },
                ),
                ValueListenableBuilder(
                  valueListenable: selectedIssue,
                  builder: (context, val, _) {
                    if (val == 'Other') {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          20.hGap,
                          TextWidget(
                            textContent: 'Reason*',
                            tStyle: style.bold16!.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          10.hGap,
                          Container(
                            height: 105.h,
                            width: MediaQuery.sizeOf(context).width,
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0xffACAEC3),
                              ),
                            ),
                            child: TextField(
                              controller: _editingController,
                              style:
                                  style.medium14!.copyWith(color: Colors.black),
                              maxLines: 6,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                hintText: 'Item defect',
                              ),
                            ),
                          ),
                        ],
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
                const Spacer(),
                CommonElevatedButton(
                  label: 'Submit',
                  onPressed: () {
                    _showCustomBottomSheet(context);
                  },
                ),
                15.hGap,
              ],
            ),
          ),
        ),
      ),
    );
  }

  _showCustomBottomSheet(BuildContext context) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      backgroundColor: Colors.white,
      elevation: 0,
      context: context,
      isScrollControlled: false,
      builder: (context) {
        Future.delayed(Duration(seconds: 3), () {
          Navigator.pop(context);
        });
        return CustomBottomSheetContent(
          height: 140.h,
          outerPadding: EdgeInsets.zero,
          widget: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomSvgIcons(
                    icon: SvgIcons.thankYouIcon,
                  ),
                  10.wGap,
                  TextWidget(
                    textContent: 'Thank you',
                    tStyle: theme
                        .extension<TextStyleThemeExtension>()!
                        .semiBold16!
                        .copyWith(color: Colors.black),
                  )
                ],
              ),
              10.hGap,
              TextWidget(
                textContent:
                    'Your issue has been noted and will be resolved within 48 hours',
                maxLines: 2,
                tStyle: theme
                    .extension<TextStyleThemeExtension>()!
                    .regularWhite13!
                    .copyWith(color: Colors.black),
              )
            ],
          ),
        );
      },
    );
  }
}
