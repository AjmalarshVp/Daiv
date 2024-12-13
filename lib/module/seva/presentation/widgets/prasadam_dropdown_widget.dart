import 'dart:ui';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common_import.dart';
import '../../../home_screen/presentation/widgets/create_temple.dart';
import '../../data/book_seva_dropdown.dart';

class PrasadamDropdownWidget extends StatefulWidget {
  final DropdownOption option;
  final VoidCallback onAddPressed;

  const PrasadamDropdownWidget({
    Key? key,
    required this.option,
    required this.onAddPressed,
  }) : super(key: key);

  @override
  _PrasadamDropdownWidgetState createState() => _PrasadamDropdownWidgetState();
}

class _PrasadamDropdownWidgetState extends State<PrasadamDropdownWidget> {
  bool _isAddButton = true;
  int _counter = 1;
  bool _isIncrementPressed = false;

  late SevaBloc _bloc;

  void _toggleVisibility() {
    setState(() {
      _isAddButton = !_isAddButton;
    });
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
      _isIncrementPressed = true; // Change border color
      Future.delayed(const Duration(milliseconds: 200), () {
        setState(() {
          _isIncrementPressed = false; // Reset border color after delay
        });
      });
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 1) {
        _counter--;
      } else {
        _isAddButton = true; // Switch back to "Add" button when counter is 1
      }
    });
  }

  @override
  void initState() {
    _bloc = SevaBloc();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Padding(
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
                    Text(
                      ' ₹${widget.option.minAmount}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF67687C),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                _isAddButton
                    ? Container(
                  decoration: BoxDecoration(
                    borderRadius:
                    const BorderRadius.all(Radius.circular(12)),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        spreadRadius: 4,
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  child: SizedBox(
                    height: 40,
                    child: UnicornOutlineButton(
                      strokeWidth: 2,
                      radius: 10,
                      gradient: const LinearGradient(colors: [
                        Color(0xffF2CF66),
                        Color(0xffFFEAAE),
                        Color(0xffCD9738)
                      ]),
                      child: const Text(
                        'Add',
                        style: TextStyle(fontSize: 16),
                      ),
                      onPressed: () {
                        _toggleVisibility();

                      },
                    ),
                  ),
                )
                    : Row(
                  children: [
                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xff67687C),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.remove,
                            color: Colors.black,
                        size: 15,),
                        onPressed: _decrementCounter,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '$_counter',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _isIncrementPressed
                              ? const Color(0xffCD9738)
                              : const Color(0xff67687C),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.add,
                            color: Colors.black,
                        size: 15,),
                        onPressed: _incrementCounter,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}