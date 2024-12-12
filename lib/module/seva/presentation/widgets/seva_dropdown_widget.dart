import 'dart:ui';
import 'package:daiv/module/seva/presentation/bloc/seva_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../common_import.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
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

  // void _onAmountChanged(String value) {
  //
  // }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: SevaBloc(),
      child: Card(
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Card(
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
                          child:
                              const Text('Add', style: TextStyle(fontSize: 16)),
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
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            elevation: 2,
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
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
                          borderSide:
                              BorderSide(color: Color(0xFF1E1E1E), width: 1.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide(color: Color(0xFF1E1E1E), width: 1.0),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide(color: Color(0xFF1E1E1E), width: 1.0),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      onChanged: (v) {
                        if (v.isNotEmpty) {
                          context
                              .read<SevaBloc>()
                              .add(ChangeButtonValue(isChange: true));
                        } else {
                          context
                              .read<SevaBloc>()
                              .add(ChangeButtonValue(isChange: false));
                        }
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ExpansionTileWithBorder extends StatefulWidget {
  final String listTileText;
  final Widget child;

  const ExpansionTileWithBorder(
      {super.key, required this.child, required this.listTileText});

  @override
  State<ExpansionTileWithBorder> createState() =>
      _ExpansionTileWithBorderState();
}

class _ExpansionTileWithBorderState extends State<ExpansionTileWithBorder> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        border: Border.all(
          color: isExpanded
              ? Theme.of(context).primaryColor
              : const Color(0xff0BFDC6).withOpacity(0.1),
          // Change border color based on expansion
          width: 2.0,
        ),
      ),
      child: ExpansionTile(
        collapsedShape: const ContinuousRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20))),
        shape: const ContinuousRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20))),
        tilePadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
        childrenPadding: EdgeInsets.zero,
        collapsedBackgroundColor: const Color(0xff141317),
        backgroundColor: const Color(0xff141317),
        trailing: isExpanded
            ? CustomSvgIcons(
                icon: SvgIcons.filterIcon,
              )
            : CustomSvgIcons(
                icon: SvgIcons.sortingIcon,
              ),
        title: Text(widget.listTileText),
        children: <Widget>[
          widget.child,
        ],
        onExpansionChanged: (bool expanded) {
          setState(() {
            isExpanded = expanded;
          });
        },
      ),
    );
  }
}
