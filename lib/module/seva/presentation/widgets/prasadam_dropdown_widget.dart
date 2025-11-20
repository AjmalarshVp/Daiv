// import 'dart:ui';
// import 'package:daiv/module/seva/bloc/seva_bloc.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../../common_import.dart';
// import '../../../home_screen/presentation/widgets/create_temple.dart';
// import '../../data/models/book_seva_dropdown.dart';
//
// class PrasadamDropdownWidget extends StatefulWidget {
//   final DropdownOption option;
//   final VoidCallback onAddPressed;
//
//   const PrasadamDropdownWidget({
//     Key? key,
//     required this.option,
//     required this.onAddPressed,
//   }) : super(key: key);
//
//   @override
//   _PrasadamDropdownWidgetState createState() => _PrasadamDropdownWidgetState();
// }
//
// class _PrasadamDropdownWidgetState extends State<PrasadamDropdownWidget> {
//   bool _isAddButton = true;
//   int _counter = 1;
//   bool _isIncrementPressed = false;
//
//   late SevaBloc _bloc;
//
//   void _toggleVisibility() {
//     setState(() {
//       _isAddButton = !_isAddButton;
//     });
//   }
//
//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//       _isIncrementPressed = true;
//       Future.delayed(const Duration(milliseconds: 200), () {
//         setState(() {
//           _isIncrementPressed = false;
//         });
//       });
//     });
//   }
//
//   void _decrementCounter() {
//     setState(() {
//       if (_counter > 1) {
//         _counter--;
//       } else {
//         _isAddButton = true;
//       }
//     });
//   }
//
//   @override
//   void initState() {
//     _bloc = SevaBloc();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider.value(
//       value: _bloc,
//       child: Padding(
//         padding: const EdgeInsets.only(bottom: 16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Image.asset(
//                   widget.option.image,
//                   width: 40,
//                   height: 40,
//                   fit: BoxFit.cover,
//                 ),
//                 const SizedBox(width: 12),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       widget.option.title,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF020101),
//                       ),
//                     ),
//                     Text(
//                       ' ₹${widget.option.minAmount}',
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFF67687C),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const Spacer(),
//                 _isAddButton
//                     ? Container(
//                   decoration: BoxDecoration(
//                     borderRadius:
//                     const BorderRadius.all(Radius.circular(12)),
//                     color: Colors.white,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.3),
//                         spreadRadius: 4,
//                         blurRadius: 10,
//                         offset: const Offset(0, 3),
//                       )
//                     ],
//                   ),
//                   child: SizedBox(
//                     height: 40,
//                     child: UnicornOutlineButton(
//                       strokeWidth: 2,
//                       radius: 10,
//                       gradient: const LinearGradient(colors: [
//                         Color(0xffF2CF66),
//                         Color(0xffFFEAAE),
//                         Color(0xffCD9738)
//                       ]),
//                       child: const Text(
//                         'Add',
//                         style: TextStyle(fontSize: 16),
//                       ),
//                       onPressed: () {
//                         _toggleVisibility();
//
//                       },
//                     ),
//                   ),
//                 )
//                     : Row(
//                   children: [
//                     Container(
//                       height: 32,
//                       width: 32,
//                       decoration: BoxDecoration(
//                         border: Border.all(
//                           color: const Color(0xff67687C),
//                           width: 1,
//                         ),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: IconButton(
//                         icon: const Icon(Icons.remove,
//                             color: Colors.black,
//                         size: 15,),
//                         onPressed: _decrementCounter,
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Text(
//                       '$_counter',
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Container(
//                       height: 32,
//                       width: 32,
//                       decoration: BoxDecoration(
//                         border: Border.all(
//                           color: _isIncrementPressed
//                               ? const Color(0xffCD9738)
//                               : const Color(0xff67687C),
//                           width: 1,
//                         ),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: IconButton(
//                         icon: const Icon(Icons.add,
//                             color: Colors.black,
//                         size: 15,),
//                         onPressed: _incrementCounter,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'dart:ui';
import 'package:daiv/module/astro/presentation/screens/astro_details_screen.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common_import.dart';
import '../../../home_screen/presentation/widgets/create_temple.dart';
import '../../bloc/seva_bloc.dart';
import '../../data/models/book_seva_dropdown.dart';
import 'delivery_widget.dart';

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
  String _selectedWeight = '';
  late SevaBloc _bloc;
  int basePrice = 800;

  final Map<String, int> _weightPrices = {
    '500 grams': 800,
    '750 grams': 1200,
    '1 kg': 1600,
  };

  final Map<String, int> _weightCounters = {
    '500 grams': 1,
    '750 grams': 1,
    '1 kg': 1,
  };

  void _toggleVisibility() {
    setState(() {
      _isAddButton = !_isAddButton;
    });
  }

  // void _incrementCounter() {
  //   setState(() {
  //     _counter++;
  //     _isIncrementPressed = true;
  //     Future.delayed(const Duration(milliseconds: 200), () {
  //       setState(() {
  //         _isIncrementPressed = false;
  //       });
  //     });
  //   });
  // }
  //
  // void _decrementCounter() {
  //   setState(() {
  //     if (_counter > 1) {
  //       _counter--;
  //     } else {
  //       _counter = 0;
  //       _isAddButton = true;
  //     }
  //   });
  // }


  void _incrementCounter() {
    setState(() {
      _weightCounters[_selectedWeight] = _weightCounters[_selectedWeight]! + 1;
    });
  }




  void _decrementCounter() {
    setState(() {
      if (_weightCounters[_selectedWeight]! > 1) {
        _weightCounters[_selectedWeight] = _weightCounters[_selectedWeight]! - 1;
      } else {
        _weightCounters[_selectedWeight] = 0;
        _isAddButton = true;
      }
    });
  }

  // int _calculateTotalPrice() {
  //   if (_selectedWeight.isEmpty) return 0;
  //   return _weightPrices[_selectedWeight]! * _counter;
  // }


  int _calculateTotalPrice() {
    int totalPrice = 0;
    _weightPrices.forEach((weight, price) {
      totalPrice += price * _weightCounters[weight]!;
    });
    return totalPrice;
  }

  @override
  void initState() {
    _bloc = SevaBloc(SevaRepositoryImpl());
    super.initState();
    _selectedWeight = '500 grams';
    _isAddButton = true;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                spreadRadius: 2,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,

                  child: Row(
                    children: [
                      Image.asset(
                        widget.option.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                      8.wGap,
                      Image.asset(
                        widget.option.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                      8.wGap,
                      Image.asset(
                        widget.option.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                      8.wGap,
                      Image.asset(
                        widget.option.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                      8.wGap,
                      Image.asset(
                        widget.option.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.option.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF020101),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.option.description,
                  style: const TextStyle(
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: CommonButton(
                        label: '500 grams',
                        onPressed: () {
                          setState(() {
                            _selectedWeight = '500 grams';
                            _isAddButton = true;
                          });
                        },
                        isSelected: _selectedWeight == '500 grams',
                        counter: _weightCounters['500 grams']!,

                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: CommonButton(
                        label: '750 grams',
                        onPressed: () {
                          setState(() {
                            _selectedWeight = '750 grams';
                            _isAddButton = true;
                          });
                        },
                        isSelected: _selectedWeight == '750 grams',
                        counter: _weightCounters['750 grams']!,

                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: CommonButton(
                        label: '1 Kg',
                        onPressed: () {
                          setState(() {
                            _selectedWeight = '1 kg';
                            _isAddButton = true;
                          });
                        },
                        isSelected: _selectedWeight == '1 kg',
                        counter: _weightCounters['1 kg']!,

                      ),
                    ),
                  ],
                ),



                const SizedBox(height: 16),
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
                :Row(
                  children: [

                      Row(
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
                              icon: const Icon(Icons.remove, color: Colors.black, size: 15),
                              onPressed: _decrementCounter,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '${_weightCounters[_selectedWeight]!}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 12),


                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xffAE6F29),
                                      Color(0xffF2CF66),
                                      Color(0xffFFEAAE),
                                      Color(0xffCD9738),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              Container(
                                height: 28,
                                width: 28,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  icon: const Icon(Icons.add, color: Colors.black, size: 15),
                                  onPressed: _incrementCounter,
                                ),
                              ),
                            ],
                          ),


                        ],
                      ),

                    Spacer(),
                    Text(
                      '₹${_calculateTotalPrice()}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}





class CommonButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isSelected;
  final int counter;
  final double width;
  final double height;
  final Color? borderColor;

  const CommonButton({
    required this.label,
    required this.onPressed,
    this.isSelected = false,
    this.counter = 1,
    this.width = 92,
    this.height = 30,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    bool showGradient = isSelected && counter > 0;

    return Container(
      decoration: BoxDecoration(
        gradient: showGradient
            ? const LinearGradient(
          colors: [
            Color(0xffAE6F29),
            Color(0xffF2CF66),
            Color(0xffFFEAAE),
            Color(0xffCD9738),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        )
            : null,
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(1.5),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
