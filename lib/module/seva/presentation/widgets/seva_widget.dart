import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/material.dart';

import 'package:daiv/module/seva/data/seva_module.dart';

class SevaModuleWidget extends StatefulWidget {
  final Seva seva;

  SevaModuleWidget({required this.seva});

  @override
  _SevaModuleWidgetState createState() => _SevaModuleWidgetState();
}

class _SevaModuleWidgetState extends State<SevaModuleWidget> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              widget.seva.image,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              widget.seva.name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF363B4B),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                _isChecked = !_isChecked;
              });
            },
            child: CustomSvgIcons(
              width: 24,
              height: 24,
              icon: _isChecked ? SvgIcons.uncheckedIcon : SvgIcons.checkedIcon,
            ),
          ),
        ],
      ),
    );
  }
}
