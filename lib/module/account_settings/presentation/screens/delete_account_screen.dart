import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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


    showModalBottomSheet(
      context: context,
      builder: (ctx) => CustomBottomSheetContent(
        height: 140,
        outerPadding: EdgeInsets.zero,
        widget: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_outline, color: Colors.green),
                Text('Deleting'),
              ],
            ),
            15.hGap,
            const Text(
              'Your account will be deleted after\n 1 week & you will be logged out permanently\n from your account',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );

    final deleteAccount = DeleteAccount(
      deleteReasonIds: [_selectedReasonId!],
      otherData: _otherReasonController.text.trim(),
    );

    try {
      final deleteAccountRepository = DeleteAccountRepository();
      final success = await deleteAccountRepository.postDeleteAccount(deleteAccount);

      if (success) {
        _showDialog(context, 'Account Deletion', 'Your account has been successfully deleted.');
        _otherReasonController.clear(); // Clear the text controller
      } else {
        _showDialog(context, 'Error', 'Failed to delete your account. Please try again.');
      }
    } catch (e) {
      _showDialog(context, 'Error', 'An error occurred: $e');
    }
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



  // @override
  // Widget build(BuildContext context) {
  //   final theme = Theme.of(context);
  //   final style = theme.extension<TextStyleThemeExtension>()!;
  //
  //   return BlocProvider(
  //     create: (context) => DeleteReasonBloc(DeleteReasonRepositoryImpl())
  //       ..add(FetchDeleteReasons()),
  //     child: BlocConsumer<DeleteReasonBloc, DeleteReasonState>(
  //       listener: (context, state) {},
  //       builder: (context, state) {
  //         return CustomScaffold(
  //           resizeToAvoidBottomInset: false,
  //           appBar: CustomAppBar(title: 'Delete Account'),
  //           body: Container(
  //             decoration: const BoxDecoration(
  //               image: DecorationImage(image: AssetImage(AssetsPath.bg), fit: BoxFit.fill),
  //             ),
  //             child: SafeArea(
  //               child: Padding(
  //                 padding: const EdgeInsets.all(15),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                   children: [
  //                     10.hGap,
  //                     TextWidget(
  //                       textContent: 'Please select a reason',
  //                       tStyle: style.bold16!.copyWith(color: const Color(0xff363B4B)),
  //                     ),
  //                     24.hGap,
  //                     SizedBox(
  //                       height: 400,
  //                       child: DeleteReasonListWidget(
  //                         selectedReasonId: _selectedReasonId,
  //                         onReasonSelected: (int? value) {
  //                           setState(() {
  //                             _selectedReasonId = value;
  //                             _otherReasonController.clear();
  //                           });
  //                         },
  //                       ),
  //                     ),
  //                     if (_selectedReasonId != null && _selectedReasonId == 10)
  //                       TextWidget(
  //                         textContent: 'Reason*',
  //                         tStyle: style.medium16!.copyWith(
  //                             color: const Color(0xff363B4B)                          ),
  //                       ),
  //                     if (_selectedReasonId != null && _selectedReasonId == 10)
  //                       Padding(
  //                       padding: const EdgeInsets.all(1.0),
  //                       child: Container(
  //                         height: 105.h,
  //                         width: MediaQuery.sizeOf(context).width,
  //
  //                         child: TextField(
  //                           controller: _otherReasonController,
  //                           style:
  //                           style.medium14!.copyWith(color: Colors.black),
  //                           maxLines: 8,
  //                           decoration: InputDecoration(
  //                             enabledBorder: OutlineInputBorder(
  //                               borderRadius: BorderRadius.circular(8),
  //                               borderSide: const BorderSide(
  //                                 color: Colors.grey,
  //                               ),
  //                             ),
  //                             border: OutlineInputBorder(
  //                               borderRadius: BorderRadius.circular(8),
  //                               borderSide: const BorderSide(
  //                                 color: Colors.transparent,
  //                               ),
  //                             ),
  //                             focusedBorder: OutlineInputBorder(
  //                               borderRadius: BorderRadius.circular(8),
  //                               borderSide: const BorderSide(
  //                                 color: Color(0xffEC9F4F),
  //                               ),
  //                             ),
  //                             disabledBorder: InputBorder.none,
  //                             hintText: 'Storage Full',
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //
  //
  //
  //                     const Spacer(),
  //
  //                     CommonElevatedButton(
  //                       onPressed: (_selectedReasonId != null &&
  //                           (_selectedReasonId != 10 || _otherReasonController.text.trim().isNotEmpty))
  //                           ? () => _handleDeleteAccount(context)
  //                           : null,
  //                       label: 'Submit',
  //                       isDisable: _selectedReasonId == null ||
  //                           (_selectedReasonId == 10 && _otherReasonController.text.trim().isEmpty),
  //                     ),
  //
  //                   ],
  //                 ),
  //               ),
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return BlocProvider(
      create: (context) => DeleteBloc(DeleteAccountRepository())
        ..add(FetchDeleteReasons()),  // Fetch reasons when the widget is built
      child: BlocConsumer<DeleteBloc, DeleteState>(
        listener: (context, state) {
          // Optionally handle side effects like errors
          if (state is DeleteErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          // Show a loading indicator while data is being fetched
          if (state is DeleteLoadingState) {
            return Center(child: CircularProgressIndicator());
          }

          // Once the reasons are loaded, update the UI
          if (state is DeleteReasonLoadedState) {
            final reasons = state.reasons;

            return CustomScaffold(
              resizeToAvoidBottomInset: false,
              appBar: CustomAppBar(title: 'Delete Account'),
              body: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(image: AssetImage(AssetsPath.bg), fit: BoxFit.fill),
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
                          textContent: 'Please select a reason',
                          tStyle: style.bold16!.copyWith(color: const Color(0xff363B4B)),
                        ),
                        24.hGap,
                        SizedBox(
                          height: 400,
                          child: DeleteReasonListWidget(
                            selectedReasonId: _selectedReasonId,
                            onReasonSelected: (int? value) {
                              setState(() {
                                _selectedReasonId = value;
                                _otherReasonController.clear();
                              });
                            },
                          ),
                        ),
                        if (_selectedReasonId != null && _selectedReasonId == 10)
                          TextWidget(
                            textContent: 'Reason*',
                            tStyle: style.medium16!.copyWith(color: const Color(0xff363B4B)),
                          ),
                        if (_selectedReasonId != null && _selectedReasonId == 10)
                          Padding(
                            padding: const EdgeInsets.all(1.0),
                            child: Container(
                              height: 105.h,
                              width: MediaQuery.sizeOf(context).width,
                              child: TextField(
                                controller: _otherReasonController,
                                style: style.medium14!.copyWith(color: Colors.black),
                                maxLines: 8,
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: const BorderSide(color: Colors.grey),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: const BorderSide(color: Colors.transparent),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: const BorderSide(color: Color(0xffEC9F4F)),
                                  ),
                                  disabledBorder: InputBorder.none,
                                  hintText: 'Storage Full',
                                ),
                              ),
                            ),
                          ),
                        const Spacer(),
                        CommonElevatedButton(
                          onPressed: (_selectedReasonId != null &&
                              (_selectedReasonId != 10 || _otherReasonController.text.trim().isNotEmpty))
                              ? () => _handleDeleteAccount(context)
                              : null,
                          label: 'Submit',
                          isDisable: _selectedReasonId == null ||
                              (_selectedReasonId == 10 && _otherReasonController.text.trim().isEmpty),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }

          // Handle the initial state or any other states if necessary
          return CustomScaffold(
            resizeToAvoidBottomInset: false,
            appBar: CustomAppBar(title: 'Delete Account'),
            body: Center(
              child: Text('Select a reason to delete your account'),
            ),
          );
        },
      ),
    );
  }






}
