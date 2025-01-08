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

class PujaDetailScreen extends StatefulWidget {
  const PujaDetailScreen({required this.args, super.key});

  final PoojaDetailArgs args;

  @override
  ProductDetailScreenState createState() => ProductDetailScreenState();
}

class ProductDetailScreenState extends State<PujaDetailScreen> {
  late PujariBloc _bloc;
  final ValueNotifier<String> dateTime =
      ValueNotifier<String>('DD/MM/YYYY - HH,AM/PM');
  final ValueNotifier<String> caste = ValueNotifier<String>('');
  final ValueNotifier<String> selectedState = ValueNotifier<String>('');
  final ValueNotifier<String> mode = ValueNotifier<String>('');

  Future<void> _pickDateTime(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, _) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.blue,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
            ),
          ),
          child: _!,
        );
      },
    );

    if (pickedDate != null) {
      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
        builder: (context, _) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Colors.blue,
                onPrimary: Colors.white,
                onSurface: Colors.black,
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red,
                ),
              ),
            ),
            child: _!,
          );
        },
      );

      if (pickedTime != null) {
        DateTime combinedDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );

        dateTime.value =
            DateFormat("yyyy-MM-dd'T'HH:mm:ss").format(combinedDateTime);
      }
    }
  }

  @override
  void initState() {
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
                      return (cur is SubCategoryDetailState);
                    },
                    builder: (context, state) {
                      if (state is SubCategoryDetailState) {
                        return PujaDetailsWidget(
                          imageUrls: state.data.imagesUrl,
                          categoryText: state.data.subCategoryNames,
                          imagePath: state.data.subCategoryImageUrl,
                          description: state.data.description,
                        );
                      } else {
                        return SizedBox(
                          height: 300.h,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }
                    },
                  ),
                  16.hGap,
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
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 8.0),
                              GestureDetector(
                                onTap: () => _pickDateTime(context),
                                child: Container(
                                  height: 52,
                                  width: 373,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: const Color(0xFFB0B0B0),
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
                                        ),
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
                            if (state.data.castes.isNotEmpty)
                              TextFieldWidget(
                                text: 'Select Caste',
                                dropdownItems: state.data.castes,
                                hintText: 'Caste', selectedValue: caste,
                                // headline: fields[index]['headline'],
                              ),
                            10.hGap,
                            if (state.data.states.isNotEmpty)
                              TextFieldWidget(
                                text: 'Select State',
                                dropdownItems: state.data.states,
                                hintText: 'State', selectedValue: selectedState,
                                // headline: fields[index]['headline'],
                              ),
                            10.hGap,
                            if (state.data.availabilityModes.isNotEmpty)
                              TextFieldWidget(
                                text: 'Select Puja Mode',
                                dropdownItems: state.data.availabilityModes,
                                hintText: 'Online/Offline', selectedValue: mode,
                                // headline: fields[index]['headline'],
                              ),
                          ],
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                  30.hGap,
                  CommonElevatedButton(
                    onPressed: () {
                      context.push(
                        Routes.selectPujariScreen,
                        extra: PujariScreenArgs(
                          date: dateTime.value,
                          state: selectedState.value,
                          caste: caste.value,
                          mode: mode.value,
                        ),
                      );
                    },
                    label: 'Select Pujari', // Label of the button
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
