import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/models/donation_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'border_gradient_button.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TempleExploreSevaWidget extends StatefulWidget {
  const TempleExploreSevaWidget({super.key});

  @override
  State<TempleExploreSevaWidget> createState() =>
      _TempleExploreSevaWidgetState();
}

class _TempleExploreSevaWidgetState extends State<TempleExploreSevaWidget> {
  bool isDateFieldVisible = false;
  final TextEditingController _dateController = TextEditingController();
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  late SevaBloc _sevaBloc;

  @override
  void initState() {
    _sevaBloc = SevaBloc(SevaRepositoryImpl());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    final size = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.only(right: 10, left: 10, bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: size.height * 0.13,
            width: size.width * 0.27,
            child: Image.asset(
              AssetsPath.homeCate,
              fit: BoxFit.fill,
            ),
          ),
          8.wGap,
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // const SizedBox(height: 8),
                const Text(
                  'Bhajan Seva',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Description: The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too.',
                  style: TextStyle(fontSize: 14),
                ),
                5.hGap,
                const Text(
                  'Resources Provided:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                const Text('1• Prasadam will be Provided.',
                    style: TextStyle(fontSize: 14)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text(
                      '₹800',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Spacer(),
                    BorderGradientButton(
                      txt: isDateFieldVisible ? appLocalization.remove :appLocalization.add,
                      onTap: () {
                        setState(() {
                          isDateFieldVisible = !isDateFieldVisible;
                        });
                      },
                    )
                  ],
                ),
                const SizedBox(height: 16),
                if (isDateFieldVisible)
                  Padding(
                    padding:  EdgeInsets.only(top: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text(
                          // 'Select Seva Date',
                          appLocalization.selectSevaDate,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _dateController,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'DD/MM/YYYY',
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.only(
                                left: 14.0, bottom: 6.0, top: 8.0),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.black),
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: const BorderSide(color: Colors.grey),
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),

                          readOnly: true,
                          onTap: () async {
                            _showCalendarBottomSheet(context);
                          },
                          // textEditingController: _dateController,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showCalendarBottomSheet(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
      ),
      builder: (context) {
        return BlocProvider.value(
          value: _sevaBloc,
          child: StatefulBuilder(builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: MediaQuery.of(context).size.height / 2,
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF000000).withOpacity(0.14),
                        blurRadius: 3,
                        spreadRadius: 1,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: TableCalendar(
                    firstDay: DateTime(2020),
                    lastDay: DateTime(2030),
                    focusedDay: _focusedDay,
                    selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                      });
                    },
                    calendarStyle: CalendarStyle(
                      defaultTextStyle:
                          const TextStyle(color: Colors.black, fontSize: 16),
                      // Default text for future dates
                      weekendTextStyle:
                          const TextStyle(color: Colors.black, fontSize: 16),
                      todayDecoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        // borderRadius: BorderRadius.circular(10),
                      ),
                      selectedDecoration: const BoxDecoration(
                        color: Colors.grey,
                      ),
                      outsideDaysVisible: false,
                    ),
                    calendarBuilders: CalendarBuilders(
                      defaultBuilder: (context, day, focusedDay) {
                        if (day.isBefore(
                            DateTime.now().subtract(const Duration(days: 1)))) {
                          return Center(
                            child: Text(
                              '${day.day}',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          );
                        }
                        return null;
                      },
                    ),
                    daysOfWeekStyle: const DaysOfWeekStyle(
                      weekendStyle: TextStyle(color: Colors.black),
                      weekdayStyle: TextStyle(color: Colors.black),
                    ),
                    headerStyle: const HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                      titleTextStyle: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                      leftChevronIcon:
                          Icon(Icons.chevron_left, color: Colors.black),
                      rightChevronIcon:
                          Icon(Icons.chevron_right, color: Colors.black),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CommonElevatedButton(
                    label: "Done",
                    onPressed: () {
                      if (_selectedDay != null) {
                        String formattedDate =
                            DateFormat("dd/MM/yyyy").format(_selectedDay!);
                        _dateController.text = formattedDate;
                        _sevaBloc.add(ProceedButton(
                            isChange: true,
                            amount: "800",
                            donationModel: DonationModel(donationValue: {
                              "Seva": 800 ?? 0,
                            })));
                        Navigator.pop(context); // Close the bottom sheet
                      }
                    },
                  ),
                ),
              ],
            );
          }),
        );
      },
    );
  }
}
