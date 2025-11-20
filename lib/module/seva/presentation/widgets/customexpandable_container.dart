// // import 'package:daiv/module/seva/presentation/widgets/seva_dropdown_widget.dart';
// // import 'package:flutter/material.dart';
// // import 'package:daiv/module/seva/presentation/widgets/prasadam_dropdown_widget.dart';
// // import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// // import '../../../../common_import.dart';
// // import '../../data/models/book_seva_dropdown.dart';
// // import 'delivery_widget.dart';
// // import 'explore_seva_widget.dart';
// //
// // class CustomExpandableContainer extends StatefulWidget {
// //   final String label;
// //   final DropdownOption? initialValue;
// //   final ValueChanged<DropdownOption?> onChanged;
// //   final List<DropdownOption> items;
// //   final DropdownWidgetType dropdownType;
// //   final bool isFilter;
// //
// //   const CustomExpandableContainer(
// //       {required this.label,
// //       required this.initialValue,
// //       required this.onChanged,
// //       required this.items,
// //       required this.dropdownType,
// //       required this.isFilter});
// //
// //   @override
// //   State<CustomExpandableContainer> createState() =>
// //       _CustomExpandableContainerState();
// // }
// //
// // enum DropdownWidgetType {
// //   SevaDropdown,
// //   PrasadamDropdown,
// //   DonationDropDowm,
// //   None
// // }
// //
// // class _CustomExpandableContainerState extends State<CustomExpandableContainer> {
// //   bool _isExpanded = false;
// //   late DropdownOption? _selectedValue;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _selectedValue = widget.initialValue;
// //     if (widget.dropdownType == DropdownWidgetType.DonationDropDowm) {
// //       _isExpanded = true;
// //     }
// //     print(".........Ajmal");
// //     print(".........Ajmal${widget.isFilter}");
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     const double collapsedHeight = 56.0;
// //     const double optionHeight = 200.0;
// //     const int maxVisibleOptions = 10;
// //
// //     double expandedHeight = (widget.items.length * optionHeight).clamp(
// //       optionHeight,
// //       maxVisibleOptions * optionHeight,
// //     );
// //
// //     return GestureDetector(
// //       onTap: () {
// //         setState(() {
// //           _isExpanded = !_isExpanded;
// //         });
// //       },
// //       child: widget.isFilter
// //           ? Column(
// //               children: [
// //                 const SizedBox(height: 20),
// //                 widget.dropdownType == DropdownWidgetType.SevaDropdown
// //                     ? ListView.builder(
// //                         physics: const NeverScrollableScrollPhysics(),
// //                         shrinkWrap: true, // Allow ListView to adjust its height
// //                         itemCount: widget.items.length,
// //                         itemBuilder: (context, index) {
// //                           return const TempleExploreSevaWidget();
// //                         },
// //                       )
// //                     : widget.dropdownType == DropdownWidgetType.DonationDropDowm
// //                         ? ListView.builder(
// //                             physics: const NeverScrollableScrollPhysics(),
// //                             shrinkWrap: true,
// //                             itemCount: 1,
// //                             // widget.items.length,
// //                             itemBuilder: (context, index) {
// //                               final option = widget.items[index];
// //                               return SevaDropdownWidget(
// //                                 option: option,
// //                                 onAddPressed: () {
// //                                   setState(() {
// //                                     _selectedValue = option;
// //                                     _isExpanded = false;
// //                                     widget.onChanged(_selectedValue);
// //                                   });
// //                                 },
// //                                 isFilter: widget.isFilter,
// //                               );
// //                             },
// //                           )
// //                         : Column(
// //                             children: [
// //                               PincodeDeliveryWidget(),
// //                               Container(
// //                                 height: 100,
// //                                 child: ListView.builder(
// //                                   physics: const NeverScrollableScrollPhysics(),
// //                                   shrinkWrap: true,
// //                                   itemCount: widget.items.length,
// //                                   itemBuilder: (context, index) {
// //                                     final option = widget.items[index];
// //                                     return PrasadamDropdownWidget(
// //                                       option: option,
// //                                       onAddPressed: () {
// //                                         setState(() {
// //                                           _selectedValue = option;
// //                                           _isExpanded = false;
// //                                           widget.onChanged(_selectedValue);
// //                                         });
// //                                       },
// //                                     );
// //                                   },
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //               ],
// //             )
// //           : AnimatedContainer(
// //               duration: const Duration(milliseconds: 300),
// //               curve: Curves.easeInOut,
// //               padding: const EdgeInsets.symmetric(horizontal: 10),
// //               decoration: BoxDecoration(
// //                 border: Border.all(
// //                   color: const Color(0xFF1E1E1E00),
// //                   width: 1,
// //                 ),
// //                 borderRadius: BorderRadius.circular(12),
// //               ),
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   Text(
// //                     _selectedValue != null
// //                         ? _selectedValue!.title
// //                         : widget.label,
// //                     style:
// //                      TextStyle(
// //                       fontSize: 16,
// //                       color:_isExpanded? Color(0xFF8D8E9F): Color(0xFF363B4B),
// //                       fontWeight: FontWeight.bold,
// //                     )
// //
// //                   ),
// //                   Container(
// //                     height: 50,
// //                     child: Row(
// //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                       crossAxisAlignment: CrossAxisAlignment.center,
// //                       children: [
// //                         Text(
// //                           _selectedValue != null
// //                               ? _selectedValue!.title
// //                               : widget.label,
// //                           style: const TextStyle(
// //                             fontSize: 16,
// //                             color: Color(0xFF363B4B),
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                         CustomSvgIcons(
// //                           icon: _isExpanded
// //                               ? SvgIcons.dropdowncollapse
// //                               : SvgIcons.dropdownexpand,
// //                           height: 9,
// //                           width: 9,
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //
// //                   // if (_isExpanded)
// //                   // Expanded(
// //                   //   child: ListView(
// //                   //     children: [
// //                   //       if (widget.dropdownType == DropdownWidgetType.PrasadamDropdown)
// //                   //         PincodeDeliveryWidget(),
// //                   //       ListView.builder(
// //                   //         itemCount: widget.items.length,
// //                   //         shrinkWrap: true,
// //                   //         physics: NeverScrollableScrollPhysics(),
// //                   //         itemBuilder: (context, index) {
// //                   //           final option = widget.items[index];
// //                   //           Widget dropdownWidget;
// //                   //           switch (widget.dropdownType) {
// //                   //             case DropdownWidgetType.SevaDropdown:
// //                   //               dropdownWidget = SevaDropdownWidget(
// //                   //                 option: option,
// //                   //                 onAddPressed: () {
// //                   //                   setState(() {
// //                   //                     _selectedValue = option;
// //                   //                     _isExpanded = false;
// //                   //                     widget.onChanged(_selectedValue);
// //                   //                   });
// //                   //                 },
// //                   //               );
// //                   //               break;
// //                   //             case DropdownWidgetType.PrasadamDropdown:
// //                   //               dropdownWidget = PrasadamDropdownWidget(
// //                   //                 option: option,
// //                   //                 onAddPressed: () {
// //                   //                   setState(() {
// //                   //                     _selectedValue = option;
// //                   //                     _isExpanded = false;
// //                   //                     widget.onChanged(_selectedValue);
// //                   //                   });
// //                   //                 },
// //                   //               );
// //                   //               break;
// //                   //           }
// //                   //           return dropdownWidget;
// //                   //         },
// //                   //       ),
// //                   //     ],
// //                   //   ),
// //                   // ),
// //
// //                   if (_isExpanded) ...[
// //                     const SizedBox(height: 20),
// //                     widget.dropdownType == DropdownWidgetType.SevaDropdown
// //                         ? ListView.builder(
// //                             physics: const NeverScrollableScrollPhysics(),
// //                             shrinkWrap:
// //                                 true, // Allow ListView to adjust its height
// //                             itemCount: widget.items.length,
// //                             itemBuilder: (context, index) {
// //                               return const TempleExploreSevaWidget();
// //                             },
// //                           )
// //                         : widget.dropdownType ==
// //                                 DropdownWidgetType.DonationDropDowm
// //                             ? ListView.builder(
// //                                 physics: const NeverScrollableScrollPhysics(),
// //                                 shrinkWrap: true,
// //                                 itemCount: 1,
// //                                 // widget.items.length,
// //                                 itemBuilder: (context, index) {
// //                                   final option = widget.items[index];
// //                                   return SevaDropdownWidget(
// //                                     option: option,
// //                                     onAddPressed: () {
// //                                       setState(() {
// //                                         _selectedValue = option;
// //                                         _isExpanded = false;
// //                                         widget.onChanged(_selectedValue);
// //                                       });
// //                                     },
// //                                     isFilter: widget.isFilter,
// //                                   );
// //                                 },
// //                               )
// //                             : Column(
// //                                 children: [
// //                                   PincodeDeliveryWidget(),
// //                                   Container(
// //                                     height: 100,
// //                                     child: ListView.builder(
// //                                       physics:
// //                                           const NeverScrollableScrollPhysics(),
// //                                       shrinkWrap: true,
// //                                       itemCount: widget.items.length,
// //                                       itemBuilder: (context, index) {
// //                                         final option = widget.items[index];
// //                                         return PrasadamDropdownWidget(
// //                                           option: option,
// //                                           onAddPressed: () {
// //                                             setState(() {
// //                                               _selectedValue = option;
// //                                               _isExpanded = false;
// //                                               widget.onChanged(_selectedValue);
// //                                             });
// //                                           },
// //                                         );
// //                                       },
// //                                     ),
// //                                   ),
// //                                 ],
// //                               ),
// //                   ],
// //                 ],
// //               ),
// //             ),
// //     );
// //   }
// // }
//
// import 'package:daiv/module/seva/presentation/widgets/seva_dropdown_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:daiv/module/seva/presentation/widgets/prasadam_dropdown_widget.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import '../../../../common_import.dart';
// import '../../data/models/book_seva_dropdown.dart';
// import 'delivery_widget.dart';
// import 'explore_seva_widget.dart';
//
// class CustomExpandableContainer extends StatefulWidget {
//   final String label;
//   final DropdownOption? initialValue;
//   final ValueChanged<DropdownOption?> onChanged;
//   final List<DropdownOption> items;
//   final DropdownWidgetType dropdownType;
//   final bool isFilter;
//
//   const CustomExpandableContainer(
//       {required this.label,
//       required this.initialValue,
//       required this.onChanged,
//       required this.items,
//       required this.dropdownType,
//       required this.isFilter});
//
//   @override
//   State<CustomExpandableContainer> createState() =>
//       _CustomExpandableContainerState();
// }
//
// enum DropdownWidgetType {
//   SevaDropdown,
//   PrasadamDropdown,
//   DonationDropDowm,
//   None
// }
//
// class _CustomExpandableContainerState extends State<CustomExpandableContainer> {
//   bool _isExpanded = false;
//   late DropdownOption? _selectedValue;
//
//   @override
//   void initState() {
//     super.initState();
//     _selectedValue = widget.initialValue;
//     print(".........Ajmal");
//     print(".........Ajmal${widget.isFilter}");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     const double collapsedHeight = 56.0;
//     const double optionHeight = 89.0;
//     const int maxVisibleOptions = 10;
//
//     double expandedHeight = (widget.items.length * optionHeight).clamp(
//       optionHeight,
//       maxVisibleOptions * optionHeight,
//     );
//
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           _isExpanded = !_isExpanded;
//         });
//       },
//       child: widget.isFilter
//           ? Column(
//               children: [
//                 const SizedBox(height: 20),
//                 widget.dropdownType == DropdownWidgetType.SevaDropdown
//                     ? ListView.builder(
//                         physics: const NeverScrollableScrollPhysics(),
//                         shrinkWrap: true, // Allow ListView to adjust its height
//                         itemCount: widget.items.length,
//                         itemBuilder: (context, index) {
//                           return const TempleExploreSevaWidget();
//                         },
//                       )
//                     : widget.dropdownType == DropdownWidgetType.DonationDropDowm
//                         ? ListView.builder(
//                             physics: const NeverScrollableScrollPhysics(),
//                             shrinkWrap: true,
//                             itemCount: 1,
//                             // widget.items.length,
//                             itemBuilder: (context, index) {
//                               final option = widget.items[index];
//                               return SevaDropdownWidget(
//                                 option: option,
//                                 onAddPressed: () {
//                                   setState(() {
//                                     _selectedValue = option;
//                                     _isExpanded = false;
//                                     widget.onChanged(_selectedValue);
//                                   });
//                                 },
//                                 isFilter: widget.isFilter,
//                               );
//                             },
//                           )
//                         : Column(
//                             children: [
//                               PincodeDeliveryWidget(),
//                               Container(
//                                 height: 100,
//                                 child: ListView.builder(
//                                   physics: const NeverScrollableScrollPhysics(),
//                                   shrinkWrap: true,
//                                   itemCount: widget.items.length,
//                                   itemBuilder: (context, index) {
//                                     final option = widget.items[index];
//                                     return PrasadamDropdownWidget(
//                                       option: option,
//                                       onAddPressed: () {
//                                         setState(() {
//                                           _selectedValue = option;
//                                           _isExpanded = false;
//                                           widget.onChanged(_selectedValue);
//                                         });
//                                       },
//                                     );
//                                   },
//                                 ),
//                               ),
//                             ],
//                           ),
//               ],
//             )
//           : AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               curve: Curves.easeInOut,
//               padding: const EdgeInsets.symmetric(horizontal: 10),
//               decoration: BoxDecoration(
//                 border: Border.all(
//                   color: const Color(0xFF1E1E1E00),
//                   width: 1,
//                 ),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     height: 50,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Text(
//                           _selectedValue != null
//                               ? _selectedValue!.title
//                               : widget.label,
//                           style: const TextStyle(
//                             fontSize: 16,
//                             color: Color(0xFF363B4B),
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         CustomSvgIcons(
//                           icon: _isExpanded
//                               ? SvgIcons.dropdowncollapse
//                               : SvgIcons.dropdownexpand,
//                           height: 9,
//                           width: 9,
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   // if (_isExpanded)
//                   // Expanded(
//                   //   child: ListView(
//                   //     children: [
//                   //       if (widget.dropdownType == DropdownWidgetType.PrasadamDropdown)
//                   //         PincodeDeliveryWidget(),
//                   //       ListView.builder(
//                   //         itemCount: widget.items.length,
//                   //         shrinkWrap: true,
//                   //         physics: NeverScrollableScrollPhysics(),
//                   //         itemBuilder: (context, index) {
//                   //           final option = widget.items[index];
//                   //           Widget dropdownWidget;
//                   //           switch (widget.dropdownType) {
//                   //             case DropdownWidgetType.SevaDropdown:
//                   //               dropdownWidget = SevaDropdownWidget(
//                   //                 option: option,
//                   //                 onAddPressed: () {
//                   //                   setState(() {
//                   //                     _selectedValue = option;
//                   //                     _isExpanded = false;
//                   //                     widget.onChanged(_selectedValue);
//                   //                   });
//                   //                 },
//                   //               );
//                   //               break;
//                   //             case DropdownWidgetType.PrasadamDropdown:
//                   //               dropdownWidget = PrasadamDropdownWidget(
//                   //                 option: option,
//                   //                 onAddPressed: () {
//                   //                   setState(() {
//                   //                     _selectedValue = option;
//                   //                     _isExpanded = false;
//                   //                     widget.onChanged(_selectedValue);
//                   //                   });
//                   //                 },
//                   //               );
//                   //               break;
//                   //           }
//                   //           return dropdownWidget;
//                   //         },
//                   //       ),
//                   //     ],
//                   //   ),
//                   // ),
//
//                   if (_isExpanded) ...[
//                     const SizedBox(height: 20),
//                     widget.dropdownType == DropdownWidgetType.SevaDropdown
//                         ? ListView.builder(
//                             physics: const NeverScrollableScrollPhysics(),
//                             shrinkWrap:
//                                 true, // Allow ListView to adjust its height
//                             itemCount: widget.items.length,
//                             itemBuilder: (context, index) {
//                               return const TempleExploreSevaWidget();
//                             },
//                           )
//                         : widget.dropdownType ==
//                                 DropdownWidgetType.DonationDropDowm
//                             ? ListView.builder(
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 shrinkWrap: true,
//                                 itemCount: 1,
//                                 // widget.items.length,
//                                 itemBuilder: (context, index) {
//                                   final option = widget.items[index];
//                                   return SevaDropdownWidget(
//                                     option: option,
//                                     onAddPressed: () {
//                                       setState(() {
//                                         _selectedValue = option;
//                                         _isExpanded = false;
//                                         widget.onChanged(_selectedValue);
//                                       });
//                                     },
//                                     isFilter: widget.isFilter,
//                                   );
//                                 },
//                               )
//                             : Column(
//                                 children: [
//                                   PincodeDeliveryWidget(),
//                                   ListView.builder(
//                                     physics:
//                                         const NeverScrollableScrollPhysics(),
//                                     shrinkWrap: true,
//                                     itemCount: widget.items.length,
//                                     itemBuilder: (context, index) {
//                                       final option = widget.items[index];
//                                       return PrasadamDropdownWidget(
//                                         option: option,
//                                         onAddPressed: () {
//                                           setState(() {
//                                             _selectedValue = option;
//                                             _isExpanded = false;
//                                             widget.onChanged(_selectedValue);
//                                           });
//                                         },
//                                       );
//                                     },
//                                   ),
//                                 ],
//                               ),
//                   ],
//                 ],
//               ),
//             ),
//     );
//   }
// }
