import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_button.dart';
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return BlocProvider(
      create: (context) => _bloc,
      child: BlocConsumer<HelpCenterBloc, HelpCenterState>(
        listener: (context, state) {
          if (state is SaveReportIssueSuccessState) {
            _showDialog(context, 'Report Saved',
                'Your issue report has been successfully saved.');
            _otherReasonController.clear(); // Clear the input fields
            _otherReasonController.clear();
          }

          if (state is SaveReportIssueErrorState) {
            _showDialog(context, 'Error',
                'Failed to save your issue report. Please try again.');
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            resizeToAvoidBottomInset: false,
            appBar: CustomAppBar(title: 'Report an issue'),
            body: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(AssetsPath.bg), fit: BoxFit.fill),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      10.hGap,
                      TextWidget(
                        textContent: 'Please select a issue',
                        tStyle: style.bold16!
                            .copyWith(color: const Color(0xff363B4B)),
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
                          textContent: 'write problem *',
                          tStyle: style.medium16!
                              .copyWith(color: const Color(0xff363B4B)),
                        ),
                      if (_selectReporAnIssueID != null &&
                          _selectReporAnIssueID == 10)
                        Padding(
                          padding: const EdgeInsets.all(1.0),
                          child: Container(
                            height: 105.h,
                            width: MediaQuery.sizeOf(context).width,
                            child: TextField(
                              controller: _otherReasonController,
                              style:
                                  style.medium14!.copyWith(color: Colors.black),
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
                                hintText: 'Item Missing',
                              ),
                            ),
                          ),
                        ),
                      const Spacer(),
                      CommonElevatedButton(
                        onPressed: (_selectReporAnIssueID != null &&
                                (_selectReporAnIssueID != 10 ||
                                    _otherReasonController.text
                                        .trim()
                                        .isNotEmpty))
                            ? () => _handleSaveReportIssue(context)
                            : null,
                        label: 'Submit',
                        isDisable: _selectReporAnIssueID == null ||
                            (_selectReporAnIssueID == 10 &&
                                _otherReasonController.text.trim().isEmpty),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
