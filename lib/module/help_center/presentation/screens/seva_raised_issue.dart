import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/help_center/presentation/widgets/issuelist_widget.dart';
import 'package:daiv/module/help_center/presentation/widgets/otherreason_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_bottom_sheet.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';

class SevaRaisedIssue extends StatefulWidget {
  final List<String> issues;

  const SevaRaisedIssue({super.key, required this.issues});

  @override
  State<SevaRaisedIssue> createState() => _SevaRaisedIssueState();
}

class _SevaRaisedIssueState extends State<SevaRaisedIssue> {
  final ValueNotifier<String> selectedIssue = ValueNotifier<String>('');
  final TextEditingController _editingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return CustomScaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppBar(
        title: 'Raise an issue',
      ),
      body: Container(
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage(AssetsPath.bg),
        //     fit: BoxFit.fill,
        //   ),
        // ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  textContent: 'Please select a reason',
                  tStyle: style.bold16!.copyWith(color: Colors.black),
                ),
                24.hGap,
                IssueListWidget(
                    issues: widget.issues, selectedIssue: selectedIssue),
                ValueListenableBuilder<String>(
                  valueListenable: selectedIssue,
                  builder: (context, val, _) {
                    if (val == 'Other') {
                      return OtherReasonWidget(controller: _editingController);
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

  void _showCustomBottomSheet(BuildContext context) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      backgroundColor: Colors.white,
      elevation: 0,
      context: context,
      isScrollControlled: false,
      builder: (context) {
        return CustomBottomSheetContent(
          height: 140.h,
          outerPadding: EdgeInsets.zero,
          widget: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomSvgIcons(icon: SvgIcons.thankYouIcon),
                  10.wGap,
                  TextWidget(
                    textContent: 'Thank you',
                    tStyle: theme
                        .extension<TextStyleThemeExtension>()!
                        .semiBold16!
                        .copyWith(color: Colors.black),
                  ),
                ],
              ),
              10.hGap,
              TextWidget(
                textContent:
                    'Your Issue has been noted and will be resolved within 48 hours',
                maxLines: 2,
                tStyle: theme
                    .extension<TextStyleThemeExtension>()!
                    .regularWhite13!
                    .copyWith(color: Colors.black),
              ),
            ],
          ),
        );
      },
    );
  }
}
