import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_bloc.dart';
import 'package:daiv/module/astro/presentation/bloc/astro_state.dart';
import 'package:daiv/module/astro/presentation/widgets/panchang_text_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:table_calendar/table_calendar.dart';

class CalenderWidget extends StatefulWidget {
  const CalenderWidget({super.key});

  @override
  State<CalenderWidget> createState() => _CalenderWidgetState();
}

class _CalenderWidgetState extends State<CalenderWidget> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  final Set<DateTime> _markedDays = {
    DateTime(2024, 12, 5),
    DateTime(2024, 12, 10),
    DateTime(2024, 12, 28),
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: size.height * 0.45,
            width: double.maxFinite,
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
                weekendTextStyle:
                    const TextStyle(color: Colors.black, fontSize: 16),
                todayDecoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent,
                  // border: Border.all(
                  //     color: Colors.grey.shade400, width: 2),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage(GifPath.selectedDate),
                  ),
                ),
                selectedDecoration: BoxDecoration(
                  color: Colors.brown.shade100,
                  shape: BoxShape.circle,
                ),
                markersAlignment: Alignment.bottomCenter,
                markerDecoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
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
                leftChevronIcon: Icon(Icons.chevron_left, color: Colors.black),
                rightChevronIcon:
                    Icon(Icons.chevron_right, color: Colors.black),
              ),
              calendarBuilders: CalendarBuilders(
                markerBuilder: (context, day, events) {
                  bool isMarked =
                      _markedDays.any((markedDay) => isSameDay(markedDay, day));
                  if (isMarked) {
                    return Positioned(
                      bottom: 5,
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    );
                  }
                  return null; // No marker for unmarked days
                },
              ),
            ),
          ),
          10.hGap,
          Container(
            width: double.maxFinite,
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
            child: BlocBuilder<AstroBloc, AstroState>(
              buildWhen: (pre, cur) {
                return (cur is AstroPanchangLoadedState);
              },
              builder: (context, state) {
                if (state is AstroPanchangLoadedState) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Panchang',
                            style: style.bold16,
                          ),
                          const Icon(CupertinoIcons.forward),
                        ],
                      ),
                      10.hGap,
                      PanchangText(
                        textExtractor: (panchang) => state.panchang.date,
                        style: style.bold14,
                        defaultMessage: "",
                      ),
                      5.hGap,
                      PanchangText(
                        textExtractor: (panchang) => state.panchang.paksha,
                        style: style.regular14?.copyWith(
                          color: theme.primaryColor,
                        ),
                        defaultMessage: "",
                      ),
                      10.hGap,
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white,
                                border: Border.all(
                                  color: theme.disabledColor.withOpacity(0.3),
                                ),
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.center,
                                  colors: [
                                    const Color(0xFF63FF14).withOpacity(0.1),
                                    Colors.white.withOpacity(0.3),
                                  ],
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Shubh Muhurat',
                                    style: style.bold14?.copyWith(
                                      color: const Color(0xFF63FF14),
                                    ),
                                  ),
                                  7.hGap,
                                  PanchangText(
                                    textExtractor: (panchang) {
                                      final start =
                                          panchang.amritKaal?.start ?? "";
                                      final end = panchang.amritKaal?.end ?? "";
                                      return (start.isNotEmpty &&
                                              end.isNotEmpty)
                                          ? "$start $end"
                                          : start.isNotEmpty
                                              ? start
                                              : end;
                                    },
                                    style: style.regular14lightGrey,
                                    defaultMessage: "",
                                  ),
                                ],
                              ),
                            ),
                          ),
                          10.wGap,
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white,
                                border: Border.all(
                                  color: theme.disabledColor.withOpacity(0.3),
                                ),
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.center,
                                  colors: [
                                    Colors.red.withOpacity(0.1),
                                    Colors.white.withOpacity(0.3),
                                  ],
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Rahu Kaal',
                                    style: style.bold14?.copyWith(
                                      color: Colors.red,
                                    ),
                                  ),
                                  7.hGap,
                                  PanchangText(
                                    textExtractor: (panchang) =>
                                        panchang.rahuKaal,
                                    style: style.regular14lightGrey,
                                    defaultMessage: "",
                                  ),
                                ],
                              ),
                            ),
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
          ),
          10.hGap,
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: theme.primaryColor.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 9,
                    ),
                  ],
                ),
                child: CustomSvgIcons(
                  icon: SvgIcons.layerIcon,
                  height: 65,
                ),
              ),
              Text(
                'Upcoming Events',
                style: style.bold16,
              ),
            ],
          ),
          SizedBox(
            width: double.maxFinite,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                  ),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('5',
                          style: style.bold22?.copyWith(
                            fontSize: 20,
                          )),
                      Text('Dec',
                          style: style.bold22?.copyWith(
                            fontSize: 20,
                          )),
                    ],
                  ),
                ),
                5.wGap,
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            'https://youmeandtrends.com/wp-content/uploads/2016/06/Dancing-Ganesha-God.jpg',
                            width: double.maxFinite,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        10.hGap,
                        Text(
                          'Ganesh Chathurthi',
                          style: style.bold16,
                        ),
                        10.hGap,
                        const Text(
                          'You will remain influential in modern activities. Everyone will be impressed by your new ideas.',
                        ),
                        10.hGap,
                        CommonElevatedButton(
                          label: 'Book Seva',
                          height: 40.h,
                          width: 120.w,
                          labelTStyle: style.medium12?.copyWith(
                            color: Colors.white,
                          ),
                          shadow: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          10.hGap,
          SizedBox(
            width: double.maxFinite,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                  ),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('18',
                          style: style.bold22?.copyWith(
                            fontSize: 20,
                          )),
                      Text('Dec',
                          style: style.bold22?.copyWith(
                            fontSize: 20,
                          )),
                    ],
                  ),
                ),
                5.wGap,
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ganesh Pooja',
                          style: style.bold16,
                        ),
                        10.hGap,
                        const Text(
                          'You will remain influential in modern activities. Everyone will be impressed by your new ideas.',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
