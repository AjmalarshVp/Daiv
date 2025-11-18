import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_bottom_sheet.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../data/delete_acc_model.dart';
import '../../domain/delete_account_repository_impl.dart';
import '../bloc/delete_account_bloc.dart';
import '../bloc/delete_account_event.dart';
import '../bloc/delete_account_state.dart';
import '../widgets/delete_reason_list_widgets.dart';

class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  int? _selectedReasonId;
  int _otherReasonId = -1;
  final TextEditingController _otherReasonController = TextEditingController();
  final FocusNode otherReason = FocusNode();

  @override
  void initState() {
    super.initState();
    _otherReasonController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _otherReasonController.dispose();
    super.dispose();
  }

  Future<void> _handleDeleteAccount(BuildContext context) async {
    BlocProvider.of<DeleteBloc>(context).add(DeleteAccountRequest(DeleteAccount(
      deleteReasonIds: [_selectedReasonId!],
      otherData: _otherReasonController.text.trim(),
    )));
  }

  _showDialog(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      builder: (ctx) => CustomBottomSheetContent(
        height: 140,
        outerPadding: EdgeInsets.zero,
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle_outline, color: Colors.green),
                Text(appLocalization.deleting),
              ],
            ),
            15.hGap,
            Text(
              appLocalization.accountDeletionNotice,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool showFab = MediaQuery.of(context).viewInsets.bottom == 0.0;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => DeleteBloc(DeleteAccountRepository())
        ..add(FetchDeleteReasons()), // Fetch reasons when the widget is built
      child: BlocConsumer<DeleteBloc, DeleteState>(
        listener: (context, state) async {
          // Optionally handle side effects like errors
          if (state is DeleteErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
          if (state is DeleteAccountSuccessState) {
            _showDialog(context);
            await Future.delayed(const Duration(seconds: 1));
            if (context.mounted) {
              context.pop();
              context.pop();
            }
          }
        },
        buildWhen: (prv, cur) {
          return cur is DeleteReasonLoadedState;
        },
        builder: (context, state) {
          if (state is DeleteReasonLoadedState) {
            final reasons = state.reasons;
            _otherReasonId = reasons.last.id;

            return CustomScaffold(
              resizeToAvoidBottomInset: true,
              appBar: CustomAppBar(title: appLocalization.deleteAccount),
              body: Container(
                // decoration: const BoxDecoration(
                //   image: DecorationImage(
                //       image: AssetImage(AssetsPath.bg), fit: BoxFit.fill),
                // ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          10.hGap,
                          TextWidget(
                            textContent: appLocalization.pleaseSelectReason,
                            tStyle: style.bold16!
                                .copyWith(color: const Color(0xff363B4B)),
                          ),
                          24.hGap,
                          DeleteReasonListWidget(
                            reasons: state.reasons,
                            selectedReasonId: _selectedReasonId,
                            onReasonSelected: (int? value) {
                              setState(() {
                                _selectedReasonId = value;
                                _otherReasonController.clear();
                              });
                            },
                          ),
                          15.hGap,
                          if (_selectedReasonId != null &&
                              _selectedReasonId == _otherReasonId)
                            Padding(
                              padding: const EdgeInsets.only(left: 14),
                              child: TextWidget(
                                textContent: appLocalization.reason,
                                tStyle: style.bold16!
                                    .copyWith(color: const Color(0xff363B4B)),
                              ),
                            ),
                          15.hGap,
                          if (_selectedReasonId != null &&
                              _selectedReasonId == _otherReasonId)
                            Padding(
                              padding: const EdgeInsets.only(left: 14),
                              child: SizedBox(
                                height: 125.h,
                                width: MediaQuery.sizeOf(context).width,
                                child: TextField(
                                  controller: _otherReasonController,
                                  style: style.medium14!
                                      .copyWith(color: Colors.black),
                                  maxLines: 8,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                    fillColor: const Color(0xffFFFFFF),
                                    // Added
                                    filled: true,
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide:
                                          const BorderSide(color: Colors.grey),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                          color: Colors.transparent),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                          color: Color(0xffEC9F4F)),
                                    ),
                                    disabledBorder: InputBorder.none,
                                    hintText: appLocalization.reason,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
              floatingActionButton: showFab
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: CommonElevatedButton(
                        onPressed: (_selectedReasonId != null &&
                                (_selectedReasonId != _otherReasonId ||
                                    _otherReasonController.text
                                        .trim()
                                        .isNotEmpty))
                            ? () => _handleDeleteAccount(context)
                            : null,
                        label: appLocalization.submit,
                        isDisable: _selectedReasonId == null ||
                            (_selectedReasonId == _otherReasonId &&
                                _otherReasonController.text.trim().isEmpty),
                      ),
                    )
                  : null,
            );
          }

          return CustomScaffold(
            resizeToAvoidBottomInset: false,
            appBar: CustomAppBar(
              title: appLocalization.deleteAccount,
            ),
            body: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        },
      ),
    );
  }
}
