// import 'package:daiv/module/pujari/domain/pujari_repo_impl.dart';
// import 'package:daiv/module/pujari/presentation/arguments/puja_details_args.dart';
// import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
// import 'package:daiv/module/pujari/presentation/widgets/puja_details_widget.dart';
// import 'package:daiv/module/pujari/presentation/widgets/textfield_widget.dart';
// import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
// import 'package:daiv/utils/common_widgets/custom_button.dart';
// import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
// import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
// import 'package:daiv/utils/constants/routes_name.dart';
// import 'package:daiv/utils/extensions/num_extensions.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:intl/intl.dart';
//
// import '../arguments/pujari_screen_args.dart';
// import '../widgets/pujari_details_screen_shimmer.dart';
//
// class PujariDetailScreen extends StatefulWidget {
//   const PujariDetailScreen({required this.args, super.key});
//
//   final PoojaDetailArgs args;
//
//   @override
//   ProductDetailScreenState createState() => ProductDetailScreenState();
// }
//
// class ProductDetailScreenState extends State<PujariDetailScreen> {
//   late PujariBloc _bloc;
//   final ValueNotifier<String> dateTime =
//       ValueNotifier<String>('DD/MM/YYYY - HH,AM/PM');
//   final ValueNotifier<String> caste = ValueNotifier<String>('');
//   final ValueNotifier<String> selectedState = ValueNotifier<String>('');
//   final ValueNotifier<String> mode = ValueNotifier<String>('');
//   final ValueNotifier<bool> isFormValid = ValueNotifier<bool>(false);
//
//   Future<void> _pickDateTime(BuildContext context) async {
//     DateTime? pickedDate = await showDatePicker(
//       context: context,
//       helpText: "Choose Date",
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//       builder: (context, _) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: Color(0xffD0CBBD),
//               onPrimary: Colors.white,
//               onSurface: Colors.black,
//             ),
//             textButtonTheme: TextButtonThemeData(
//               style: TextButton.styleFrom(
//                 foregroundColor: const Color(0xffAE6F29),
//               ),
//             ),
//           ),
//           child: _!,
//         );
//       },
//     );
//
//     // if (pickedDate != null) {
//     //   TimeOfDay? pickedTime = await showTimePicker(
//     //     context: context,
//     //     initialTime: TimeOfDay.now(),
//     //     builder: (context, _) {
//     //       return Theme(
//     //         data: Theme.of(context).copyWith(
//     //           colorScheme: const ColorScheme.light(
//     //             primary: Color(0xffD0CBBD),
//     //             onPrimary: Color(0xffAE6F29),
//     //             onSurface: Colors.black,
//     //           ),
//     //           textButtonTheme: TextButtonThemeData(
//     //             style: TextButton.styleFrom(
//     //               foregroundColor: Color(0xffAE6F29),
//     //             ),
//     //           ),
//     //         ),
//     //         child: _!,
//     //       );
//     //     },
//
//     if (pickedDate != null) {
//       TimeOfDay? pickedTime = await showTimePicker(
//         context: context,
//         initialTime: TimeOfDay.now(),
//         builder: (context, child) {
//           return Theme(
//             data: Theme.of(context).copyWith(
//               colorScheme: const ColorScheme.light(
//                 primary: Color(0xffD0CBBD), // Dial hand color
//                 onPrimary: Color(0xffAE6F29), // Text color on selected items
//                 onSurface: Colors.black, // Unselected text color
//                 surface: Colors.white,
//               ),
//               timePickerTheme: TimePickerThemeData(
//                 dayPeriodColor: MaterialStateColor.resolveWith((states) {
//                   if (states.contains(MaterialState.selected)) {
//                     return Color(0xffD0CBBD); // Background of selected AM/PM
//                   }
//                   return Colors.grey.shade200; // Background of unselected AM/PM
//                 }),
//                 dayPeriodTextColor: MaterialStateColor.resolveWith((states) {
//                   if (states.contains(MaterialState.selected)) {
//                     return Color(0xffAE6F29); // Text color of selected AM/PM
//                   }
//                   return Colors.black; // Text color of unselected AM/PM
//                 }),
//               ),
//               textButtonTheme: TextButtonThemeData(
//                 style: TextButton.styleFrom(
//                   foregroundColor: const Color(0xffAE6F29),
//                 ),
//               ),
//             ),
//             child: child!,
//           );
//         },
//       );
//
//       if (pickedTime != null) {
//         DateTime combinedDateTime = DateTime(
//           pickedDate.year,
//           pickedDate.month,
//           pickedDate.day,
//           pickedTime.hour,
//           pickedTime.minute,
//         );
//
//         dateTime.value =
//             DateFormat("dd/MM/yyyy - hh:mm a").format(combinedDateTime);
//         // DateFormat("yyyy-MM-dd'T'HH:mm:ss").format(combinedDateTime);
//       }
//     }
//   }
//
//   void _validateForm() {
//     isFormValid.value = dateTime.value != 'DD/MM/YYYY - HH,AM/PM' &&
//         selectedState.value.isNotEmpty &&
//         mode.value.isNotEmpty;
//   }
//
//   @override
//   void initState() {
//     dateTime.addListener(_validateForm);
//     selectedState.addListener(_validateForm);
//     mode.addListener(_validateForm);
//     _bloc = PujariBloc(PujariRepoImpl())
//       ..add(GetSubCategoryDetail(id: widget.args.id));
//
//     _bloc.add(GetAllOptions());
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return CustomScaffold(
//       appBar: CustomAppBar(
//         title: widget.args.pujaType,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 15.w),
//             child: BlocProvider(
//               create: (context) => _bloc,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   BlocBuilder<PujariBloc, PujariState>(
//                     buildWhen: (pre, cur) {
//                       return (cur is SubCategoryDetailState ||
//                           cur is PujaFavAddedState);
//                     },
//                     builder: (context, state) {
//                       if (state is SubCategoryDetailState) {
//                         //return const PujaDetailScreenShimmer();
//                         return PujaDetailsWidget(
//                           imageUrls: state.data.imagesUrl,
//                           categoryText: state.data.subCategoryNames,
//                           imagePath: state.data.subCategoryImageUrl,
//                           description: state.data.description,
//                           isFav: state.data.favourite ?? false,
//                           pujaId: state.data.id,
//                           pujariBloc: _bloc,
//                         );
//                       } else {
//                         return const PujaDetailScreenShimmer();
//                       }
//                     },
//                   ),
//                   10.hGap,
//                   Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 10.0),
//                     child: ValueListenableBuilder(
//                         valueListenable: dateTime,
//                         builder: (context, val, _) {
//                           return Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 'Select Puja Date/Time',
//                                 style: TextStyle(
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: 18,
//                                     fontFamily: "CabinetGrotesk"),
//                               ),
//                               const SizedBox(height: 8.0),
//                               GestureDetector(
//                                 onTap: () => _pickDateTime(context),
//                                 child: Container(
//                                   height: 52,
//                                   width: MediaQuery.of(context).size.width,
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(12),
//                                     border: Border.all(
//                                       color: const Color(0xFFB0B0B0),
//                                       width: 1.0,
//                                     ),
//                                   ),
//                                   padding: const EdgeInsets.all(16.0),
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text(
//                                         dateTime.value,
//                                         style: TextStyle(
//                                             fontSize: 16.0,
//                                             color: dateTime.value !=
//                                                     'DD/MM/YYYY - HH,AM/PM'
//                                                 ? Colors.black
//                                                 : const Color(0xFFB0B0B0),
//                                             fontFamily: "CabinetGrotesk"),
//                                       ),
//                                       SvgPicture.asset(
//                                         SvgIcons.calendar2,
//                                         width: 24.0,
//                                         height: 24.0,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           );
//                         }),
//                   ),
//                   BlocBuilder<PujariBloc, PujariState>(
//                     buildWhen: (pre, cur) {
//                       return (cur is OptionsState);
//                     },
//                     builder: (context, state) {
//                       if (state is OptionsState) {
//                         return Column(
//                           children: [
//                             // if (state.data.castes.isNotEmpty)
//                             //   TextFieldWidget(
//                             //     text: 'Select Caste',
//                             //     dropdownItems: state.data.castes,
//                             //     hintText: 'Caste', selectedValue: caste,
//                             //     // headline: fields[index]['headline'],
//                             //   ),
//                             13.hGap,
//                             if (state.data.states.isNotEmpty)
//                               TextFieldWidget(
//                                 text: 'Select State',
//                                 dropdownItems: state.data.states,
//                                 hintText: 'State', selectedValue: selectedState,
//                                 // headline: fields[index]['headline'],
//                               ),
//                             17.hGap,
//                             if (state.data.availabilityModes.isNotEmpty)
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   const Text(
//                                     "Select Puja Mode",
//                                     style: TextStyle(
//                                         fontWeight: FontWeight.w600,
//                                         fontSize: 18,
//                                         color: Colors.black,
//                                         fontFamily: "CabinetGrotesk"),
//                                   ),
//                                   6.hGap,
//                                   const Text.rich(TextSpan(
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Color(0xFF67687C),
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                       text: 'Offline: ',
//                                       children: <InlineSpan>[
//                                         TextSpan(
//                                             text:
//                                                 'Purohit will visit your location to perform the puja in person',
//                                             style: TextStyle(
//                                               fontSize: 14,
//                                               color: Color(0xFF67687C),
//                                               fontWeight: FontWeight.w500,
//                                             )),
//                                       ])),
//                                   const Text.rich(TextSpan(
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: Color(0xFF67687C),
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                       text: 'Online:  ',
//                                       children: <InlineSpan>[
//                                         TextSpan(
//                                             text:
//                                                 'Join a live session where the Purohit guides you to perform the puja at home',
//                                             style: TextStyle(
//                                               fontSize: 14,
//                                               color: Color(0xFF67687C),
//                                               fontWeight: FontWeight.w500,
//                                             )),
//                                       ])),
//                                   TextFieldWidget(
//                                     text: '',
//                                     dropdownItems: state.data.availabilityModes
//                                         .where((mode) =>
//                                             mode.toLowerCase() != 'both')
//                                         .toList(),
//                                     hintText: 'Online/Offline',
//                                     selectedValue: mode,
//                                     // headline: fields[index]['headline'],
//                                   ),
//                                 ],
//                               ),
//                           ],
//                         );
//                       } else {
//                         return const SizedBox.shrink();
//                       }
//                     },
//                   ),
//                   30.hGap,
//                   ValueListenableBuilder<bool>(
//                     valueListenable: isFormValid,
//                     builder: (context, isEnabled, _) {
//                       return CommonElevatedButton(
//                         isDisable: !isEnabled,
//                         onPressed: isEnabled
//                             ? () {
//                                 context.push(
//                                   Routes.selectPujariScreen,
//                                   extra: PujariScreenArgs(
//                                       date: dateTime.value,
//                                       state: selectedState.value,
//                                       caste: caste.value,
//                                       mode: mode.value,
//                                       subCategory: widget.args.id),
//                                 );
//                               }
//                             : null, // disables the button
//                         label: 'Select Pujari',
//                       );
//                     },
//                   ),
//                   15.hGap,
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:daiv/module/pujari/domain/pujari_repo_impl.dart';
import 'package:daiv/module/pujari/presentation/arguments/puja_details_args.dart';
import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
import 'package:daiv/module/pujari/presentation/widgets/puja_details_widget.dart';
import 'package:daiv/module/pujari/presentation/widgets/textfield_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../arguments/pujari_screen_args.dart';
import '../widgets/pujari_details_screen_shimmer.dart';

class PujariDetailScreen extends StatefulWidget {
  const PujariDetailScreen({required this.args, super.key});

  final PoojaDetailArgs args;

  @override
  ProductDetailScreenState createState() => ProductDetailScreenState();
}

class ProductDetailScreenState extends State<PujariDetailScreen> {
  late PujariBloc _bloc;
  final ValueNotifier<String> dateTime =
      ValueNotifier<String>('DD/MM/YYYY - HH,AM/PM');
  final ValueNotifier<String> caste = ValueNotifier<String>('');
  final ValueNotifier<String> selectedState = ValueNotifier<String>('');
  final ValueNotifier<String> mode = ValueNotifier<String>('');
  final ValueNotifier<bool> isFormValid = ValueNotifier<bool>(false);

  showPopUp() async {
    return ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please select a time at least 30 minutes from now."),
      ),
    );
  }

  Future<void> _pickDateTime(BuildContext context) async {
    DateTime now = DateTime.now();

    // --------- DATE PICKER ---------
    DateTime? pickedDate = await showDatePicker(
      context: context,
      helpText: "Choose Date",
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xffD0CBBD),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Color(0xffAE6F29),
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate == null) return;

    // --------- TIME PICKER ---------
    TimeOfDay initialTime = TimeOfDay.now();

    bool isToday = pickedDate.year == now.year &&
        pickedDate.month == now.month &&
        pickedDate.day == now.day;

    if (isToday) {
      DateTime after30 = now.add(const Duration(minutes: 30));
      initialTime = TimeOfDay(hour: after30.hour, minute: after30.minute);
    }

    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xffD0CBBD),
              onPrimary: Color(0xffAE6F29),
              onSurface: Colors.black,
              surface: Colors.white,
            ),
            timePickerTheme: TimePickerThemeData(
              dayPeriodColor: MaterialStateColor.resolveWith((states) {
                if (states.contains(MaterialState.selected)) {
                  return Color(0xffD0CBBD);
                }
                return Colors.grey.shade200;
              }),
              dayPeriodTextColor: MaterialStateColor.resolveWith((states) {
                if (states.contains(MaterialState.selected)) {
                  return Color(0xffAE6F29);
                }
                return Colors.black;
              }),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Color(0xffAE6F29),
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime == null) return;

    // --------- VALIDATION ---------
    DateTime selectedDateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    if (isToday) {
      // 👉 IMPORTANT FIX: use fresh time
      DateTime freshNow = DateTime.now();
      DateTime after30 = freshNow.add(const Duration(minutes: 30));

      if (selectedDateTime.isBefore(after30)) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Invalid Time"),
            content: const Text(
              "Please select a time at least 30 minutes from now.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK", style: TextStyle(color: Colors.black)),
              ),
            ],
          ),
        );
        return;
      }
    }

    // -------- SAVE DATE & TIME --------
    dateTime.value =
        DateFormat("dd/MM/yyyy - hh:mm a").format(selectedDateTime);
  }

  // Future<void> _pickDateTime(BuildContext context) async {
  //   DateTime today = DateTime.now();
  //
  //   // ✔ Allow today and future dates
  //   DateTime? pickedDate = await showDatePicker(
  //     context: context,
  //     helpText: "Choose Date",
  //     initialDate: today,
  //     firstDate: today,
  //     // allow current date
  //     lastDate: DateTime(2100),
  //     builder: (context, _) {
  //       return Theme(
  //         data: Theme.of(context).copyWith(
  //           colorScheme: const ColorScheme.light(
  //             primary: Color(0xffD0CBBD),
  //             onPrimary: Colors.white,
  //             onSurface: Colors.black,
  //           ),
  //           textButtonTheme: TextButtonThemeData(
  //             style: TextButton.styleFrom(
  //               foregroundColor: Color(0xffAE6F29),
  //             ),
  //           ),
  //         ),
  //         child: _!,
  //       );
  //     },
  //   );
  //
  //   if (pickedDate != null) {
  //     TimeOfDay? pickedTime = await showTimePicker(
  //       context: context,
  //       initialTime: TimeOfDay.now(),
  //       builder: (context, child) {
  //         return Theme(
  //           data: Theme.of(context).copyWith(
  //             colorScheme: const ColorScheme.light(
  //               primary: Color(0xffD0CBBD),
  //               onPrimary: Color(0xffAE6F29),
  //               onSurface: Colors.black,
  //               surface: Colors.white,
  //             ),
  //             timePickerTheme: TimePickerThemeData(
  //               dayPeriodColor: MaterialStateColor.resolveWith((states) {
  //                 if (states.contains(MaterialState.selected)) {
  //                   return Color(0xffD0CBBD);
  //                 }
  //                 return Colors.grey.shade200;
  //               }),
  //               dayPeriodTextColor: MaterialStateColor.resolveWith((states) {
  //                 if (states.contains(MaterialState.selected)) {
  //                   return Color(0xffAE6F29);
  //                 }
  //                 return Colors.black;
  //               }),
  //             ),
  //             textButtonTheme: TextButtonThemeData(
  //               style: TextButton.styleFrom(
  //                 foregroundColor: Color(0xffAE6F29),
  //               ),
  //             ),
  //           ),
  //           child: child!,
  //         );
  //       },
  //     );
  //
  //     if (pickedTime != null) {
  //       DateTime combinedDateTime = DateTime(
  //         pickedDate.year,
  //         pickedDate.month,
  //         pickedDate.day,
  //         pickedTime.hour,
  //         pickedTime.minute,
  //       );
  //
  //       dateTime.value =
  //           DateFormat("dd/MM/yyyy - hh:mm a").format(combinedDateTime);
  //     }
  //   }
  // }

  void _validateForm() {
    isFormValid.value = dateTime.value != 'DD/MM/YYYY - HH,AM/PM' &&
        selectedState.value.isNotEmpty &&
        mode.value.isNotEmpty;
  }

  @override
  void initState() {
    dateTime.addListener(_validateForm);
    selectedState.addListener(_validateForm);
    mode.addListener(_validateForm);
    _bloc = PujariBloc(PujariRepoImpl())
      ..add(GetSubCategoryDetail(id: widget.args.id));

    _bloc.add(GetAllOptions());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.pujaType,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: BlocProvider(
              create: (context) => _bloc,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BlocBuilder<PujariBloc, PujariState>(
                    buildWhen: (pre, cur) {
                      return (cur is SubCategoryDetailState ||
                          cur is PujaFavAddedState);
                    },
                    builder: (context, state) {
                      if (state is SubCategoryDetailState) {
                        return PujaDetailsWidget(
                          imageUrls: state.data.imagesUrl,
                          categoryText: state.data.subCategoryNames,
                          imagePath: state.data.subCategoryImageUrl,
                          description: state.data.description,
                          isFav: state.data.favourite ?? false,
                          pujaId: state.data.id,
                          pujariBloc: _bloc,
                        );
                      } else {
                        return const PujaDetailScreenShimmer();
                      }
                    },
                  ),
                  10.hGap,
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: ValueListenableBuilder(
                        valueListenable: dateTime,
                        builder: (context, val, _) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Select Puja Date/Time',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18,
                                    fontFamily: "CabinetGrotesk"),
                              ),
                              const SizedBox(height: 8.0),
                              GestureDetector(
                                onTap: () => _pickDateTime(context),
                                child: Container(
                                  height: 52,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Color(0xFFB0B0B0),
                                      width: 1.0,
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(16.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        dateTime.value,
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            color: dateTime.value !=
                                                    'DD/MM/YYYY - HH,AM/PM'
                                                ? Colors.black
                                                : const Color(0xFFB0B0B0),
                                            fontFamily: "CabinetGrotesk"),
                                      ),
                                      SvgPicture.asset(
                                        SvgIcons.calendar2,
                                        width: 24.0,
                                        height: 24.0,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                  ),
                  BlocBuilder<PujariBloc, PujariState>(
                    buildWhen: (pre, cur) {
                      return (cur is OptionsState);
                    },
                    builder: (context, state) {
                      if (state is OptionsState) {
                        return Column(
                          children: [
                            13.hGap,
                            if (state.data.states.isNotEmpty)
                              TextFieldWidget(
                                text: 'Select State',
                                dropdownItems: state.data.states,
                                hintText: 'State',
                                selectedValue: selectedState,
                              ),
                            17.hGap,
                            if (state.data.availabilityModes.isNotEmpty)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Select Puja Mode",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18,
                                        color: Colors.black,
                                        fontFamily: "CabinetGrotesk"),
                                  ),
                                  6.hGap,
                                  const Text.rich(TextSpan(
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF67687C),
                                        fontWeight: FontWeight.w600,
                                      ),
                                      text: 'Offline: ',
                                      children: <InlineSpan>[
                                        TextSpan(
                                            text:
                                                'Purohit will visit your location to perform the puja in person',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Color(0xFF67687C),
                                              fontWeight: FontWeight.w500,
                                            )),
                                      ])),
                                  const Text.rich(TextSpan(
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF67687C),
                                        fontWeight: FontWeight.w600,
                                      ),
                                      text: 'Online:  ',
                                      children: <InlineSpan>[
                                        TextSpan(
                                            text:
                                                'Join a live session where the Purohit guides you to perform the puja at home',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Color(0xFF67687C),
                                              fontWeight: FontWeight.w500,
                                            )),
                                      ])),
                                  // const Text.rich(TextSpan(
                                  //     style: TextStyle(
                                  //       fontSize: 14,
                                  //       color: Color(0xFF67687C),
                                  //       fontWeight: FontWeight.w600,
                                  //     ),
                                  //     text: 'Both:  ',
                                  //     children: <InlineSpan>[
                                  //       TextSpan(
                                  //           text:
                                  //           'Purohit can perform the puja either in-person or via live session depending on availability',
                                  //           style: TextStyle(
                                  //             fontSize: 14,
                                  //             color: Color(0xFF67687C),
                                  //             fontWeight: FontWeight.w500,
                                  //           )),
                                  //     ])),
                                  TextFieldWidget(
                                    text: '',
                                    dropdownItems: state.data.availabilityModes,
                                    hintText: 'Online/Offline',
                                    selectedValue: mode,
                                  ),
                                ],
                              ),
                          ],
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                  30.hGap,
                  ValueListenableBuilder<bool>(
                    valueListenable: isFormValid,
                    builder: (context, isEnabled, _) {
                      return CommonElevatedButton(
                        isDisable: !isEnabled,
                        onPressed: isEnabled
                            ? () {
                                context.push(
                                  Routes.selectPujariScreen,
                                  extra: PujariScreenArgs(
                                      date: dateTime.value,
                                      state: selectedState.value,
                                      caste: caste.value,
                                      mode: mode.value,
                                      subCategory: widget.args.id),
                                );
                              }
                            : null,
                        label: 'Select Pujari',
                      );
                    },
                  ),
                  15.hGap,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
