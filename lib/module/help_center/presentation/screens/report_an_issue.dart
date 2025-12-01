import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_snack_bar.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/model/save_report_issue_model.dart';
import '../../domain/help_center_repository_impl.dart';
import '../bloc/help_center_bloc.dart';
import '../bloc/help_center_event.dart';
import '../bloc/help_center_state.dart';
import '../widgets/repoprt_an_issuess_widget.dart';

class ReportAnIssueScreen extends StatefulWidget {
  const ReportAnIssueScreen({super.key});

  @override
  State<ReportAnIssueScreen> createState() => _ReportAnIssueScreenState();
}

class _ReportAnIssueScreenState extends State<ReportAnIssueScreen> {
  late HelpCenterBloc _bloc;

  int? _selectReporAnIssueID;
  final TextEditingController _otherReasonController = TextEditingController();
  final FocusNode otherReason = FocusNode();
  bool loading = false;

  @override
  void initState() {
    super.initState();
    _bloc = HelpCenterBloc(HelpCenterRepositoryImpl())
      ..add(FetchReportAnIssue());
    _otherReasonController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _otherReasonController.dispose();
    super.dispose();
  }

  Future<void> _handleSaveReportIssue(BuildContext context) async {
    final saveReportIssue = SaveReportIssue(
      helpIds: [_selectReporAnIssueID!],
      // Replace with the actual selected help ID
      otherData: _otherReasonController.text.trim(),
      additionalInfo: _otherReasonController.text.trim(),
    );

    // showModalBottomSheet(
    //   context: context,
    //   builder: (ctx) => CustomBottomSheetContent(
    //     height: 140,
    //     outerPadding: EdgeInsets.zero,
    //     widget: Column(
    //       crossAxisAlignment: CrossAxisAlignment.center,
    //       children: [
    //         const Row(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             Icon(Icons.check_circle_outline, color: Colors.green),
    //             Text('Saving Issue'),
    //           ],
    //         ),
    //         15.hGap,
    //         const Text(
    //           'Your issue report is being saved.\nPlease wait for confirmation.',
    //           textAlign: TextAlign.center,
    //         ),
    //       ],
    //     ),
    //   ),
    // );

    // try {
    print('object--------------0');

    _bloc.add(SaveReportIssueRequest(saveReportIssue: saveReportIssue));
    // final helpCenterRepository =
    //     HelpCenterRepositoryImpl(); // Use the existing repository
    // final success =
    //     await helpCenterRepository.saveReportIssue(saveReportIssue);

    // } catch (e) {
    //   _showDialog(context, 'Error', 'An error occurred: $e');
    // }
  }

  void _showDialog(BuildContext context, String title, String message) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: TextWidget(
          textContent: title,
          tStyle: style.bold16!.copyWith(
            color: Colors.black,
          ),
        ),
        content: TextWidget(
          textContent: message,
          tStyle: style.regular14!.copyWith(
            color: Colors.black,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.push(
                Routes.raisedIssueScreen,
              );
              Navigator.of(ctx).pop();
            },
            child: const Text(
              'OK',
              style: TextStyle(
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future _showSuccessBottomSheet(BuildContext context) async {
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
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomSvgIcons(
                    icon: SvgIcons.checkicon,
                  ),
                  6.wGap,
                  TextWidget(
                    tStyle: style.bold18!.copyWith(
                      color: Colors.black,
                    ),
                    textContent: 'Thank you',
                  ),
                ],
              ),
              8.hGap,
              TextWidget(
                textContent:
                    'Your issue has been noted and will be\n resolved within 48 hours',
                tStyle: style.semiBold14!.copyWith(
                  color: Colors.grey,
                ),
                tAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => _bloc,
      child: BlocListener<HelpCenterBloc, HelpCenterState>(
        listenWhen: (pre, cur) {
          return (cur is SaveReportIssueSuccessState) ||
              (cur is SaveReportIssueErrorState);
        },
        listener: (context, state) {
          if (state is SaveReportIssueSuccessState) {
            CustomSnackBar(
                    message:
                        'Your issue has been noted and will be\n resolved within 48 hours',
                    context: context)
                .showSuccess();
            // _showSuccessBottomSheet(context);
            // _otherReasonController.text = '';
            context.pop();
          }

          if (state is SaveReportIssueErrorState) {
            _showDialog(context, 'Error',
                'Failed to save your issue report. Please try again.');
          }
        },
        child: CustomScaffold(
          appBar: CustomAppBar(title: appLocalization.raiseAnIssue),
          body: SafeArea(
            child: Container(
              // decoration: const BoxDecoration(
              //   image: DecorationImage(
              //       image: AssetImage(AssetsPath.bg), fit: BoxFit.fill),
              // ),
              child: SingleChildScrollView(
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        10.hGap,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 34.w),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: TextWidget(
                              textContent: appLocalization.pleaseSelectAnIssue,
                              tStyle: style.bold16!
                                  .copyWith(color: const Color(0xff363B4B)),
                            ),
                          ),
                        ),
                        24.hGap,
                        SizedBox(
                          height: 400,
                          child: ReportAnIssuesListWidget(
                            selectedReasonId: _selectReporAnIssueID,
                            onReasonSelected: (int? value) {
                              setState(() {
                                _selectReporAnIssueID = value;
                                _otherReasonController.clear();
                              });
                            },
                          ),
                        ),
                        if (_selectReporAnIssueID != null &&
                            _selectReporAnIssueID == 10)
                          TextWidget(
                            textContent: appLocalization.reason,
                            tStyle: style.medium16!
                                .copyWith(color: const Color(0xff363B4B)),
                          ),
                        if (_selectReporAnIssueID != null &&
                            _selectReporAnIssueID == 10)
                          Padding(
                            padding: const EdgeInsets.all(1.0),
                            child: SizedBox(
                              height: 105.h,
                              width: MediaQuery.sizeOf(context).width,
                              child: TextField(
                                controller: _otherReasonController,
                                style: style.medium14!
                                    .copyWith(color: Colors.black),
                                maxLines: 8,
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: const BorderSide(
                                      color: Colors.grey,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: const BorderSide(
                                      color: Colors.transparent,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: const BorderSide(
                                      color: Color(0xffEC9F4F),
                                    ),
                                  ),
                                  disabledBorder: InputBorder.none,
                                ),
                                // inputFormatters: [
                                // FilteringTextInputFormatter.allow(
                                //     RegExp(r'[a-zA-Z0-9]')),
                                // FilteringTextInputFormatter.deny(
                                //     RegExp(r'^\d+$')),
                                // ],
                              ),
                            ),
                          ),
                        if (_selectReporAnIssueID != null &&
                            _selectReporAnIssueID == 10)
                          15.hGap
                        else
                          150.hGap,
                        CommonElevatedButton(
                          onPressed: (_selectReporAnIssueID != null &&
                                  (_selectReporAnIssueID != 10 ||
                                      _otherReasonController.text
                                          .trim()
                                          .isNotEmpty))
                              ? () {
                                  _handleSaveReportIssue(context);
                                }
                              : null,
                          label: appLocalization.submit,
                          isDisable: _selectReporAnIssueID == null ||
                              (_selectReporAnIssueID == 10 &&
                                  _otherReasonController.text.trim().isEmpty),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
