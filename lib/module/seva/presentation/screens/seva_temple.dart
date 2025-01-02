import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/module/pujari_screen/presentation/widgets/calender_field_widget.dart';
import 'package:daiv/module/seva/arguments/seva_arguments.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/new_details_screen_args.dart';
import 'package:daiv/module/seva/data/seva_temple_screen_args.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/widgets/dottedline_widget.dart';
import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/explore_temple.dart';
import '../../data/temple_details.dart';
import '../widgets/book_seva_widget.dart';
import '../widgets/donation_items_widget.dart';
import '../widgets/temple_details_widget.dart';
import '../widgets/temple_widgets.dart';

class SevaTempleScreen extends StatefulWidget {
  final SevaTempleScreenArgs sevaArgs;

  const SevaTempleScreen({super.key, required this.sevaArgs});

  @override
  State<SevaTempleScreen> createState() => _SevaTempleScreenState();
}

class _SevaTempleScreenState extends State<SevaTempleScreen> {
  TempleWithSevasModel? templeWithSevas;
  DateTime _selectedDate = DateTime.now();

  List<Seva> selectedSevaList = [];
  double totalAmount = 0;

  void _showDatePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, setState) {
          return Padding(
            padding: EdgeInsets.only(
              left: 16.0,
              right: 16.0,
              bottom: MediaQuery.of(context).viewInsets.bottom + 16.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Choose Date",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: CustomSvgIcons(
                        icon: SvgIcons.closeIcon,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TableCalendar(
                  enabledDayPredicate: (day) {
                    return !day.isBefore(DateTime.now());
                  },
                  firstDay: DateTime.utc(2000, 1, 1),
                  lastDay: DateTime.utc(2100, 12, 31),
                  focusedDay: _selectedDate,
                  selectedDayPredicate: (day) => isSameDay(day, _selectedDate),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDate = selectedDay;
                    });
                  },
                  calendarStyle: CalendarStyle(
                    selectedDecoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      shape: BoxShape.circle,
                    ),
                    todayDecoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                  ),
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                  ),
                ),
                10.hGap,
                Divider(),
                10.hGap,
                Row(
                  children: [
                    Expanded(
                      child: CommonElevatedButton(
                        label: 'Done',
                      ),
                    ),
                  ],
                ),
                5.hGap,
              ],
            ),
          );
        });
      },
    );
  }

  void _addSevas(Seva seva) {
    if (!selectedSevaList.contains(seva)) {
      selectedSevaList.add(seva);
      setState(() {
        totalAmount += seva.price ?? 0;
      });
      print('total amount -> $totalAmount');
    }
  }

  void _removeSevas(Seva seva) {
    if (selectedSevaList.contains(seva)) {
      selectedSevaList.remove(seva);
      setState(() {
        totalAmount -= seva.price ?? 0;
      });
    }
  }

  void _showSelectedSevas() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) => Container(
            padding: const EdgeInsets.all(20),
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Review',
                      style: Theme.of(context)
                          .extension<TextStyleThemeExtension>()!
                          .bold14,
                    ),
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: CustomSvgIcons(
                        icon: SvgIcons.closeIcon,
                      ),
                    ),
                  ],
                ),
                10.hGap,
                ...List.generate(
                  selectedSevaList.length,
                  (idx) => Card(
                    margin: const EdgeInsets.symmetric(
                      vertical: 10,
                    ),
                    color: Colors.white,
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Seva',
                                style: Theme.of(context)
                                    .extension<TextStyleThemeExtension>()!
                                    .regular14lightGrey,
                              ),
                              Text(
                                '${selectedSevaList[idx].itemName}',
                                style: Theme.of(context)
                                    .extension<TextStyleThemeExtension>()!
                                    .regular14lightGrey,
                              ),
                            ],
                          ),
                          5.hGap,
                          DottedLine(
                            color: Theme.of(context).disabledColor,
                          ),
                          5.hGap,
                          Align(
                            alignment: Alignment.topLeft,
                            child: Text(
                              'Date: ${DateFormat('dd MMM yyy').format(_selectedDate)}',
                            ),
                          ),
                          5.hGap,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _removeSevas(
                                      selectedSevaList[idx],
                                    );
                                  });
                                  if (selectedSevaList.isEmpty) {
                                    context.pop();
                                  }
                                },
                                child: const GradientBorderContainer(
                                  width: 117,
                                  height: 32,
                                  padding: EdgeInsets.all(8),
                                  gradientColors: [
                                    Color(0xFFFFEAAE),
                                    Color(0xFFCD9738)
                                  ],
                                  child: Text('Remove'),
                                ),
                              ),
                              Text(
                                '₹${selectedSevaList[idx].price}',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return BlocProvider(
      create: (context) => SevaBloc(SevaRepositoryImpl())
        ..add(
          GetSevaByTempleEvent(
            item: widget.sevaArgs.itemType,
            templeId: widget.sevaArgs.temple.templeId.toString(),
          ),
        ),
      child: BlocConsumer<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is TempleSevaDataLoadedState) {
            templeWithSevas = state.templeData;
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              title: widget.sevaArgs.temple.templeName ?? '',
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  TempleImage(
                    templeImages: [
                      widget.sevaArgs.temple.templeThumbnailUrl ?? ''
                    ],
                  ),
                  const SizedBox(height: 5),
                  if (templeWithSevas != null)
                    Column(
                      children: [
                        TempleDetailsWidget(
                          temple: templeWithSevas!,
                          onJoinPressed: () {},
                        ),
                        const SizedBox(height: 5),
                        if (templeWithSevas!.sevas.isNotEmpty)
                          Card(
                            elevation: 3,
                            margin: const EdgeInsets.all(8),
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    templeWithSevas!.sevas.first.itemName ??
                                        '',
                                    style: style.bold14,
                                  ),
                                  5.hGap,
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      templeWithSevas!
                                              .sevas.first.thumbnailUrl ??
                                          '',
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  5.hGap,
                                  Text.rich(
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                    TextSpan(
                                      text: 'Description: ',
                                      style: style.bold12,
                                      children: [
                                        TextSpan(
                                          text: templeWithSevas!
                                              .sevas.first.description,
                                          style: style.regular12?.copyWith(
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  10.hGap,
                                  Text('Resource Provided:',
                                      style: style.bold14),
                                  Text(
                                    '${templeWithSevas?.sevas.first.itemName} will be provided',
                                  ),
                                  10.hGap,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '₹${templeWithSevas?.sevas.first.price}',
                                        style: style.bold16,
                                      ),
                                      GestureDetector(
                                        onTap: () => _addSevas(
                                          templeWithSevas!.sevas.first,
                                        ),
                                        child:
                                            const GradientBorderContainer(
                                          width: 117,
                                          height: 32,
                                          padding: EdgeInsets.all(8),
                                          gradientColors: [
                                            Color(0xFFFFEAAE),
                                            Color(0xFFCD9738)
                                          ],
                                          child: Text('Add'),
                                        ),
                                      ),
                                    ],
                                  ),
                                  10.hGap,
                                  Text(
                                    'Select Seva Date',
                                    style: style.medium16,
                                  ),
                                  10.hGap,
                                  GestureDetector(
                                    onTap: () {
                                      _showDatePicker(context);
                                    },
                                    child: GradientBorderContainer(
                                      child: Row(
                                        children: [
                                          Text(
                                            DateFormat('dd/MM/yyyy')
                                                .format(_selectedDate),
                                          ),
                                          5.wGap,
                                          CustomSvgIcons(
                                            icon: SvgIcons.calendar2,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  10.hGap,
                                ],
                              ),
                            ),
                          ),
                        10.hGap,
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Image.asset(AssetsPath.Group3),
                              5.wGap,
                              Text(
                                'More Sevas at this temple',
                                style: style.bold16,
                              ),
                            ],
                          ),
                        ),
                        if (templeWithSevas!.sevas.length > 1)
                          ...List.generate(
                            templeWithSevas!.sevas.length - 1,
                            (idx) => Card(
                              elevation: 3,
                              margin: const EdgeInsets.all(8),
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${templeWithSevas!.sevas[idx + 1].itemName}',
                                      style: style.bold14,
                                    ),
                                    5.hGap,
                                    ClipRRect(
                                      borderRadius:
                                          BorderRadius.circular(12),
                                      child: Image.network(
                                        '${templeWithSevas!.sevas[idx + 1].thumbnailUrl}',
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    5.hGap,
                                    Text.rich(
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      TextSpan(
                                        text: 'Description: ',
                                        style: style.bold12,
                                        children: [
                                          TextSpan(
                                            text:
                                                '${templeWithSevas!.sevas[idx + 1].description}',
                                            style:
                                                style.regular12?.copyWith(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    10.hGap,
                                    Text('Resource Provided:',
                                        style: style.bold14),
                                    Text(
                                      '${templeWithSevas!.sevas[idx + 1].itemName} will be provided',
                                    ),
                                    10.hGap,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '₹${templeWithSevas!.sevas[idx + 1].price}',
                                          style: style.bold16,
                                        ),
                                        GestureDetector(
                                          onTap: () => _addSevas(
                                            templeWithSevas!.sevas[idx + 1],
                                          ),
                                          child:
                                              const GradientBorderContainer(
                                            width: 117,
                                            height: 32,
                                            padding: EdgeInsets.all(8),
                                            gradientColors: [
                                              Color(0xFFFFEAAE),
                                              Color(0xFFCD9738)
                                            ],
                                            child: Text('Add'),
                                          ),
                                        ),
                                      ],
                                    ),
                                    10.hGap,
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    )
                  else
                    const Center(child: CircularProgressIndicator())
                ],
              ),
            ),
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Divider(
                  color: theme.disabledColor,
                ),
                Row(
                  children: [
                    Visibility(
                      visible: selectedSevaList.isNotEmpty,
                      child: GestureDetector(
                        onTap: _showSelectedSevas,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            children: [
                              Column(
                                children: [
                                  Text(
                                    '₹$totalAmount',
                                    style: style.bold14,
                                  ),
                                  5.hGap,
                                  Text(
                                    '${selectedSevaList.length} Items',
                                    style: style.regular12,
                                  ),
                                ],
                              ),
                              10.wGap,
                              Icon(
                                CupertinoIcons.chevron_up,
                                color: theme.disabledColor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 70,
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: CommonElevatedButton(
                          label: 'Proceed',
                          isDisable: selectedSevaList.isEmpty,
                          bgColor:
                              selectedSevaList.isEmpty ? Colors.grey : null,
                          onPressed: () {
                            context.push(
                              Routes.newDetailsScreen,
                              extra: NewDetailsScreenArgs(
                                temple: widget.sevaArgs.temple,
                                itemType: widget.sevaArgs.itemType,
                                itemId: widget.sevaArgs.itemId,
                                totalAmount: totalAmount,
                                selectedDate: _selectedDate,
                                selectedSevas: selectedSevaList,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
