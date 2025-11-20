// import 'package:daiv/module/seva/bloc/seva_bloc.dart';
// import 'package:daiv/module/seva/data/models/donation_model.dart';
// import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../../common_import.dart';
// import '../../../home_screen/presentation/widgets/create_temple.dart';
// import '../../data/models/book_seva_dropdown.dart';
//
// class SevaDropdownWidget extends StatefulWidget {
//   final DropdownOption option;
//   final VoidCallback onAddPressed;
//   final bool isFilter;
//
//   const SevaDropdownWidget(
//       {Key? key,
//       required this.option,
//       required this.onAddPressed,
//       required this.isFilter})
//       : super(key: key);
//
//   @override
//   _SevaDropdownWidgetState createState() => _SevaDropdownWidgetState();
// }
//
// bool buttonValue = false;
//
// class _SevaDropdownWidgetState extends State<SevaDropdownWidget> {
//   bool _isTextFieldVisible = false;
//   bool _isAddButton = true;
//
//   late SevaBloc _bloc;
//
//   final TextEditingController _amountController = TextEditingController();
//
//   void _toggleVisibility() {
//     setState(() {
//       _isTextFieldVisible = !_isTextFieldVisible;
//       _isAddButton = !_isAddButton;
//     });
//   }
//
//   @override
//   void initState() {
//     _bloc = SevaBloc(SevaRepositoryImpl());
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider.value(
//       value: _bloc,
//       child: Padding(
//         padding: const EdgeInsets.only(bottom: 16.0),
//         child: widget.isFilter
//             ? Column(
//                 children: [
//                   Card(
//                     child: Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Column(
//                         children: [
//                           Row(
//                             children: [
//                               Image.asset(
//                                 widget.option.image,
//                                 width: 40,
//                                 height: 40,
//                                 fit: BoxFit.cover,
//                               ),
//                               const SizedBox(width: 12),
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     widget.option.title,
//                                     style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                       color: Color(0xFF020101),
//                                     ),
//                                   ),
//                                   Text("Minimum amount - ₹800"),
//                                 ],
//                               ),
//                             ],
//                           ),
//                           Text(
//                               "Description: The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too. ")
//                         ],
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8.0),
//                     child: TextField(
//                       controller: _amountController,
//                       decoration: InputDecoration(
//                         hintText: 'Amount',
//                         suffixIcon: Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: SizedBox(
//                             width: 150,
//                             child: BlocListener<SevaBloc, SevaState>(
//                               listener: (context, state) {},
//                               child: BlocBuilder<SevaBloc, SevaState>(
//                                 builder: (context, state) {
//                                   if (state is ChangeButtonState) {
//                                     buttonValue = state.isChange;
//                                   }
//
//                                   return ElevatedButton(
//                                     onPressed: () {
//                                       _bloc.add(ProceedButton(
//                                           isChange: true,
//                                           amount: _amountController.text,
//                                           donationModel:
//                                               DonationModel(donationValue: {
//                                             widget.option.title: int.tryParse(
//                                                     _amountController.text) ??
//                                                 0,
//                                           })));
//                                     },
//                                     style: ElevatedButton.styleFrom(
//                                       elevation: 2,
//                                       padding: const EdgeInsets.symmetric(
//                                           horizontal: 12, vertical: 8),
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(12),
//                                         side: const BorderSide(
//                                           color: Color(0xFFAE6F29),
//                                           width: 1.0,
//                                         ),
//                                       ),
//                                     ),
//                                     child: const Text(
//                                       'Add',
//                                       style: TextStyle(
//                                           fontSize: 18, color: Colors.grey),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ),
//                           ),
//                         ),
//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(
//                               color: Color(0xFF1E1E1E00), width: 1.0),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(
//                               color: Color(0xFF1E1E1E00), width: 1.0),
//                         ),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(
//                               color: Color(0xFF1E1E1E00), width: 1.0),
//                         ),
//                       ),
//                       keyboardType: TextInputType.number,
//                       onChanged: (v) {
//                         if (v.isNotEmpty && !buttonValue) {
//                           _bloc.add(ChangeButtonValue(
//                             isChange: true,
//                           ));
//                         }
//                       },
//                     ),
//                   ),
//                 ],
//               )
//             : Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Image.asset(
//                         widget.option.image,
//                         width: 40,
//                         height: 40,
//                         fit: BoxFit.cover,
//                       ),
//                       const SizedBox(width: 12),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             widget.option.title,
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                               color: Color(0xFF020101),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const Spacer(),
//                       Container(
//                         decoration: BoxDecoration(
//                             borderRadius:
//                                 const BorderRadius.all(Radius.circular(12)),
//                             color: Colors.white,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.transparent.withOpacity(0.3),
//                                 spreadRadius: 4,
//                                 blurRadius: 10,
//                                 offset: const Offset(0, 3),
//                               )
//                             ]),
//                         child: SizedBox(
//                           height: 40,
//                           child: UnicornOutlineButton(
//                             strokeWidth: 2,
//                             radius: 10,
//                             gradient: const LinearGradient(colors: [
//                               //
//                               Color(0xffF2CF66),
//                               Color(0xffFFEAAE),
//                               Color(0xffCD9738)
//                             ]),
//                             child: const Text('Add',
//                                 style: TextStyle(fontSize: 16)),
//                             onPressed: _toggleVisibility,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Minimum Amount - ₹${widget.option.minAmount}',
//                         style: const TextStyle(
//                           fontSize: 12,
//                           color: Color(0xFF67687C),
//                         ),
//                       ),
//                     ],
//                   ),
//                   if (_isTextFieldVisible)
//                     Padding(
//                       padding: const EdgeInsets.only(top: 8.0),
//                       child: TextField(
//                         controller: _amountController,
//                         decoration: InputDecoration(
//                           hintText: 'Amount',
//                           suffixIcon: Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: SizedBox(
//                               width: 150,
//                               child: BlocListener<SevaBloc, SevaState>(
//                                 listener: (context, state) {},
//                                 child: BlocBuilder<SevaBloc, SevaState>(
//                                   builder: (context, state) {
//                                     if (state is ChangeButtonState) {
//                                       buttonValue = state.isChange;
//                                     }
//
//                                     return ElevatedButton(
//                                       onPressed: () {
//                                         _bloc.add(ProceedButton(
//                                             isChange: true,
//                                             amount: _amountController.text,
//                                             donationModel:
//                                                 DonationModel(donationValue: {
//                                               widget.option.title: int.tryParse(
//                                                       _amountController.text) ??
//                                                   0,
//                                             })));
//                                       },
//                                       style: ElevatedButton.styleFrom(
//                                         elevation: 2,
//                                         padding: const EdgeInsets.symmetric(
//                                             horizontal: 12, vertical: 8),
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius:
//                                               BorderRadius.circular(12),
//                                           side: const BorderSide(
//                                             color: Color(0xFFAE6F29),
//                                             width: 1.0,
//                                           ),
//                                         ),
//                                       ),
//                                       child: const Text(
//                                         'Donate',
//                                         style: TextStyle(
//                                             fontSize: 18, color: Colors.grey),
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),
//                             ),
//                           ),
//                           enabledBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: const BorderSide(
//                                 color: Color(0xFF1E1E1E00), width: 1.0),
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: const BorderSide(
//                                 color: Color(0xFF1E1E1E00), width: 1.0),
//                           ),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: const BorderSide(
//                                 color: Color(0xFF1E1E1E00), width: 1.0),
//                           ),
//                         ),
//                         keyboardType: TextInputType.number,
//                         onChanged: (v) {
//                           if (v.isNotEmpty && !buttonValue) {
//                             _bloc.add(ChangeButtonValue(
//                               isChange: true,
//                             ));
//                           }
//                         },
//                       ),
//                     ),
//                 ],
//               ),
//       ),
//     );
//   }
// }
