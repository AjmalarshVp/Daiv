import 'package:daiv/module/seva/presentation/widgets/temple_details_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class PincodeDeliveryWidget extends StatefulWidget {
  @override
  _PincodeDeliveryWidgetState createState() => _PincodeDeliveryWidgetState();
}

class _PincodeDeliveryWidgetState extends State<PincodeDeliveryWidget> {
  TextEditingController _pincodeController = TextEditingController();
  String _selectedWeight = '';

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(
          appLocalization.checkDelivery,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: TextField(
                    controller: _pincodeController,
                    decoration: InputDecoration(
                      hintText: appLocalization.enterPincode,
                      hintStyle:TextStyle(color: Color(0xFF8D8E9F)) ,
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
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: Color(0xFF1E1E1E00), width: 1.0),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              CustomButton(
                label: appLocalization.check,
                textColor: Colors.black,
                bgColor: Colors.white,
                height: 40,
                width: 100,
                onPressed: () {},
              )
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              CustomSvgIcons(icon: SvgIcons.box),
               Text(
                appLocalization.expectedDeliveryIn5to6Days,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 16),

        ],
      ),
    );
  }
}
