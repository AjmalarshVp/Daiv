import 'package:daiv/module/seva/presentation/widgets/temple_details_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';

class PincodeDeliveryWidget extends StatefulWidget {
  @override
  _PincodeDeliveryWidgetState createState() => _PincodeDeliveryWidgetState();
}

class _PincodeDeliveryWidgetState extends State<PincodeDeliveryWidget> {
  TextEditingController _pincodeController = TextEditingController();
  String _selectedWeight = '';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Check Delivery',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 40,
                  child: TextField(
                    controller: _pincodeController,
                    decoration: InputDecoration(
                      hintText: 'Enter Pincode',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                        BorderSide(color: Color(0xFF1E1E1E00), width: 1.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                        BorderSide(color: Color(0xFF1E1E1E00), width: 1.0),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                        BorderSide(color: Color(0xFF1E1E1E00), width: 1.0),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ),
              SizedBox(width: 8),
              CustomButton(
                label: 'Check',
                textColor: Colors.black,
                bgColor: Colors.white,
                height: 40,
                width: 100,
                onPressed: () {},
              )
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              CustomSvgIcons(icon: SvgIcons.box),
              Text(
                'Expected delivery in 5-6 days',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CommonButton(
                label: '500 grams',
                onPressed: () {
                  setState(() {
                    _selectedWeight = '500 grams';
                  });
                },
                isSelected: _selectedWeight == '500 grams',
                height: 28,
                width: 92,
              ),
              CommonButton(
                label: '750 grams',
                onPressed: () {
                  setState(() {
                    _selectedWeight = '750 grams';
                  });
                },
                isSelected: _selectedWeight == '750 grams',
                height: 28,
                width: 92,
              ),
              CommonButton(
                label: '1 kg',
                onPressed: () {
                  setState(() {
                    _selectedWeight = '1 kg';
                  });
                },
                isSelected: _selectedWeight == '1 kg',
                height: 28,
                width: 92,
              ),
            ],
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}

class CommonButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isSelected;
  final double width;
  final double height;

  const CommonButton({
    required this.label,
    required this.onPressed,
    this.isSelected = false,
    this.width = 100,
    this.height = 40,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          side: BorderSide(
            color: isSelected ? Color(0xFFAE6F29) : Colors.grey,
            width: 1.0,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'data',
          style: TextStyle(
            fontSize: 14,
            color:  Colors.black,
          ),
        ),
      ),
    );
  }
}
