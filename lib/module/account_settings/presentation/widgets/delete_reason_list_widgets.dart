import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../common_import.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../bloc/delete_acc_reason_bloc.dart';
import '../bloc/delete_acc_reason_state.dart';
import '../screens/delete_account_screen_backup.dart';

class DeleteReasonListWidget extends StatelessWidget {
  final ValueChanged<int?> onReasonSelected;
  final int? selectedReasonId;

  const DeleteReasonListWidget({
    Key? key,
    required this.onReasonSelected,
    this.selectedReasonId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TextStyleThemeExtension textStyleExtension =
        Theme.of(context).extension<TextStyleThemeExtension>()!;

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return BlocBuilder<DeleteReasonBloc, DeleteReasonState>(
      builder: (context, state) {
        if (state is DeleteReasonLoadingState) {
          return const Center(child: Text("Loading..."));
        } else if (state is DeleteReasonLoadedState) {
          final reasons = state.reasons;

          return ListView.separated(
            separatorBuilder: (context, index) => 10.hGap,
            itemCount: reasons.length,
            itemBuilder: (context, i) {
              final reason = reasons[i];
              return Align(
                alignment: Alignment.centerLeft, // Align to the left
                child: Container(
                  margin: const EdgeInsets.all(1),
                  child: DeleteReasonWidget(
                      title: reason.reason,
                      value: reason.id,
                      groupValue: selectedReasonId ??
                          0, // Use selectedReasonId from parent
                      onChanged: (int? selectedValue) {
                        onReasonSelected(
                            selectedValue); // Notify the parent widget
                      },
                      theme: textStyleExtension,
                      style: textStyleExtension.regular18),
                ),
              );
            },
          );
        } else if (state is DeleteReasonErrorState) {
          return Center(child: Text(state.message));
        } else {
          return const Center(child: Text('No reasons available.'));
        }
      },
    );
  }
}

class DeleteReasonWidget extends StatelessWidget {
  final String title;
  final int value;
  final int groupValue;
  final ValueChanged<int?> onChanged;
  final TextStyleThemeExtension theme;
  final TextStyle? style;

  const DeleteReasonWidget({
    Key? key,
    required this.title,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.theme,
    this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 1.w),
      title: Padding(
        padding: const EdgeInsets.all(1.0),
        child: TextWidget(
          textContent: title,
          tStyle: GoogleFonts.manrope(
            fontSize: 15.0,
            fontWeight: FontWeight.w600,
            height: 19.6 / 16.0,
            color: const Color(0xff363B4B),
            decoration: TextDecoration.none,
          ),
          tAlign: TextAlign.start,
        ),
      ),
      leading: Transform.scale(
        scale: 1.5,
        child: Radio<int>(
          value: value,
          groupValue: groupValue,
          onChanged: onChanged,
          activeColor: const Color(0xffEC9F4F),
        ),
      ),
      visualDensity: VisualDensity.compact,
      minLeadingWidth: 0,
    );
  }
}
