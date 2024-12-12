import 'dart:ui';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../common_import.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../../home_screen/presentation/widgets/create_temple.dart';
import '../../data/book_seva_dropdown.dart';
import 'changenotifier.dart';




class SevaDropdownWidget extends StatefulWidget {
  final DropdownOption option;
  final VoidCallback onAddPressed;

  const SevaDropdownWidget({
    Key? key,
    required this.option,
    required this.onAddPressed,
  }) : super(key: key);

  @override
  _SevaDropdownWidgetState createState() => _SevaDropdownWidgetState();
}

class _SevaDropdownWidgetState extends State<SevaDropdownWidget> {
  bool _isTextFieldVisible = false;
  bool _isAddButton = true;
  bool _isAmountEntered = false;

  void _toggleVisibility() {
    setState(() {
      _isTextFieldVisible = !_isTextFieldVisible;
      _isAddButton = !_isAddButton;
    });
  }

  void _onAmountChanged(String value) {
    context.read<TextFieldStateNotifier>().setTextFieldActive(value.isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                widget.option.image,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.option.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF020101),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // CommonElevatedButton(
              //   label: _isAddButton ? 'Add' : 'Remove',
              //   bgColor: Colors.white,
              //   borderRadius: BorderRadius.circular(8),
              //   width: 117,
              //   height: 32,
              //   color: Color(0xFFF2CF66),
              //   onPressed: _toggleVisibility,
              // ),

              Container(
                decoration: BoxDecoration(
                    borderRadius:
                    const BorderRadius.all(Radius.circular(12)),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.transparent.withOpacity(0.3),
                        spreadRadius: 4,
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      )
                    ]),
                child: SizedBox(
                  height: 40,
                  child: UnicornOutlineButton(
                    strokeWidth: 2,
                    radius: 10,
                    gradient: const LinearGradient(colors: [
                      //
                      Color(0xffF2CF66),
                      Color(0xffFFEAAE),
                      Color(0xffCD9738)
                    ]),
                    child: const Text('Add',
                        style: TextStyle(fontSize: 16)),
                    onPressed: _toggleVisibility,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Minimum Amount - ₹${widget.option.minAmount}',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF67687C),
                ),
              ),
            ],
          ),
          if (_isTextFieldVisible)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Amount',
                  suffixIcon: ElevatedButton(
                    onPressed: () {

                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 2,
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Click',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Color(0xFF1E1E1E), width: 1.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Color(0xFF1E1E1E), width: 1.0),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Color(0xFF1E1E1E), width: 1.0),
                  ),
                ),
                keyboardType: TextInputType.number,
                onChanged: _onAmountChanged,
              ),
            ),
        ],
      ),
    );
  }
}