import 'package:flutter/material.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';

class HundiWidget extends StatefulWidget {
  final Function(String) onRedeemMudrasSelected;
  final Function(String) onPettyAmountEntered;

  const HundiWidget({Key? key,
    required this.onRedeemMudrasSelected,
    required this.onPettyAmountEntered,

  }) : super(key: key);

  @override
  State<HundiWidget> createState() => _HundiWidgetState();
}

class _HundiWidgetState extends State<HundiWidget> {
  final TextEditingController _amountController = TextEditingController();
  bool _isChecked = false;

  void _toggleCheck() {
    setState(() {
      _isChecked = !_isChecked;
    });

    if (_isChecked) {
      widget.onRedeemMudrasSelected('Redeem Mudras (398)');
    } else {
      widget.onRedeemMudrasSelected('');
    }
  }

  void _onAmountChanged(String amount) {
    widget.onPettyAmountEntered(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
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
                  'Hundi/Petti',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _amountController,
                  onChanged: _onAmountChanged,
                  decoration: InputDecoration(
                    hintText: 'Amount',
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
                const SizedBox(height: 12),
                const Text(
                  'Your kindness fuels devotion',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF2C2C39),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        Container(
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CustomSvgIcons(icon: SvgIcons.coin),
                    const SizedBox(width: 8),
                    Text(
                     'Redeem Mudras (398)',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: _toggleCheck,
                  child: CustomSvgIcons(
                    width: 24,
                    height: 24,
                    icon: _isChecked ?
                    SvgIcons.uncheckedIcon
                        : SvgIcons.checkedIcon,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
