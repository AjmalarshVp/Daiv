// import 'package:daiv/utils/common_widgets/custom_button.dart';
// import 'package:flutter/material.dart';
//
// import '../../../../utils/common_widgets/custom_app_bar.dart';
// import '../../../../utils/common_widgets/custom_border_widget.dart';
// import '../../../../utils/common_widgets/custom_scaffold.dart';
// import '../../../../utils/constants/assets_path.dart';
// import '../../../store/address/presentation/widgets/add_address_widget.dart';
// import '../widget/phone_number_widget.dart';
//
// class AddAddressScreen extends StatefulWidget {
//   const AddAddressScreen({Key? key}) : super(key: key);
//
//   @override
//   _AddAddressScreenState createState() => _AddAddressScreenState();
// }
//
// final List<Map<String, dynamic>> wrapFields = [
//   {'text': 'Country*'},
//   {'text': 'State*'},
// ];
// final List<Map<String, dynamic>> fields = [
//   {'text': 'Flat no/Builder name*'},
//   {'text': 'Locality / Street / Area*'},
// ];
//
// class _AddAddressScreenState extends State<AddAddressScreen> {
//   final TextEditingController _textFieldController = TextEditingController();
//   bool isDefaultAddress = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return CustomScaffold(
//       appBar: CustomAppBar(title: 'Add Address'),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment:
//                   CrossAxisAlignment.start, // Aligns all children to the left
//               children: [
//                 GestureDetector(
//                   onTap: handleUseCurrentLocation,
//                   child: CustomPaint(
//                     painter: GradientBorderPainter(),
//                     child: Container(
//                       height: 48,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                       padding: const EdgeInsets.all(12),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment
//                             .start, // Aligns the children to the left
//                         crossAxisAlignment: CrossAxisAlignment
//                             .center, // Aligns items vertically at the center
//                         children: [
//                           Image.asset(
//                             AssetsPath.location,
//                             width: 40,
//                             height: 40,
//                           ),
//                           const SizedBox(width: 8),
//                           const Text(
//                             'Use current location',
//                             style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                                 fontFamily: 'Manrope'),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Wrap(
//                   spacing: 8.0,
//                   runSpacing: 8.0,
//                   children: wrapFields.map((field) {
//                     return SizedBox(
//                       width: 150,
//                       child: AddAddressWidget(
//                         text: field['text'],
//                       ),
//                     );
//                   }).toList(),
//                 ),
//                 const SizedBox(height: 16),
//                 ListView.separated(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: fields.length,
//                   itemBuilder: (context, index) {
//                     return AddAddressWidget(
//                       text: fields[index]['text'],
//                     );
//                   },
//                   separatorBuilder: (context, index) {
//                     return const SizedBox(height: 14.0);
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text(
//                       'Use as Default Address',
//                       style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black,
//                           fontFamily: 'Manrope'),
//                     ),
//                     Switch(
//                       value: isDefaultAddress,
//                       onChanged: (value) {
//                         setState(() {
//                           isDefaultAddress = value;
//                         });
//                       },
//                       activeColor: const Color(0xFFCD9738),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 AddAddressWidget(text: 'Contact name*'),
//                 const SizedBox(height: 24),
//                 PhoneNumberField(
//                   label: 'Phone number',
//                   isRequired: true,
//                   keyboardType: TextInputType.phone,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter a phone number';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 24),
//                 CommonElevatedButton(label: 'Save address',onPressed: (){
//
//                 },),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   void handleUseCurrentLocation() {}
// }
