import 'package:daiv/module/seva/presentation/widgets/border_gradient_button.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class HundiWidget extends StatefulWidget {
  final TextEditingController amountController;
  final VoidCallback onAddClick;

  const HundiWidget({
    Key? key,
    required this.amountController,
    required this.onAddClick,
  }) : super(key: key);

  @override
  State<HundiWidget> createState() => _HundiWidgetState();
}

class _HundiWidgetState extends State<HundiWidget> {
  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFAE6F29),
            Color(0xFFF2CF66),
            Color(0xFFFFEAAE),
            Color(0xFFCD9738),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
             appLocalization.hundiPetti,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 50.h,
                    child: TextField(

                      controller: widget.amountController,
                      decoration: InputDecoration(
                        hintText: appLocalization.amount,
                        hintStyle: const TextStyle(color: Color(0xFF8D8E9F)),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Color(0xFF1E1E1E00), width: 1.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Color(0xFF1E1E1E00), width: 1.0),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ),
                10.wGap,
                BorderGradientButton(
                  txt: appLocalization.add,
                  onTap: widget.onAddClick,
                ),
              ],
            ),
            const SizedBox(height: 12),
             Text(
              // 'Your Kindness Fuels Devotion',
              appLocalization.yourKindnessFuelsDevotion,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF2C2C39),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
