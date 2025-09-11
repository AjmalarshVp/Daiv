import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../config/ui_themes/style/text_style_theme_extension.dart';

class CustomSuccessDialog extends StatelessWidget {
  final String amount;
  final bool isSuccess;

  const CustomSuccessDialog({
    super.key,
    required this.amount,
    this.isSuccess = false,
  });

  @override
  Widget build(BuildContext context) {
    final statusText =
        isSuccess ? "Payment successful" : "Payment unsuccessful";
    final statusStyle = isSuccess
        ? Theme.of(context).extension<TextStyleThemeExtension>()!.medium18Green
        : Theme.of(context).extension<TextStyleThemeExtension>()!.medium18Red;
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      contentPadding: const EdgeInsets.all(20),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomSvgIcons(
            icon: isSuccess ? SvgIcons.checkmarkCircle : SvgIcons.cancelCircle,
            height: 48.h,
            width: 48.w,
          ),
          const SizedBox(height: 12),
          Text(
            "₹ $amount",
            style: Theme.of(context)
                .extension<TextStyleThemeExtension>()!
                .semiBold20,
          ),
          const SizedBox(
            height: 12,
          ),
          Text(
            statusText,
            style: statusStyle,
          ),
          const SizedBox(height: 12),
          Text(
            isSuccess
                ? "We are pleased to confirm your payment was successful."
                : "Unfortunately, your payment attempt was unsuccessful",
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey, fontSize: 14),
          )
        ],
      ),
    );
  }
}
