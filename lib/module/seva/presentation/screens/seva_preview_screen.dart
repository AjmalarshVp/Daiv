import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari/presentation/screens/booked_pujari_screen.dart';
import 'package:daiv/module/seva/data/models/book_seva_model.dart';
import 'package:daiv/module/seva/data/args/details_args_screen.dart';
import 'package:daiv/module/seva/presentation/args/add_seva_details_args.dart';
import 'package:daiv/module/seva/presentation/screens/seva_explore_landing_screen.dart';
import 'package:daiv/module/seva/presentation/widgets/dottedline_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../bloc/seva_bloc.dart';
import '../../domain/seva_repository_impl.dart';

class SevaPreviewScreen extends StatefulWidget {
  const SevaPreviewScreen({super.key, required this.args});

  final SevaAddDetailsArgsAddress args;

  @override
  State<SevaPreviewScreen> createState() => _SevaPreviewScreenState();
}

class _SevaPreviewScreenState extends State<SevaPreviewScreen> {
  late SevaBloc _sevaBloc;

  @override
  void initState() {
    _sevaBloc = SevaBloc(SevaRepositoryImpl());

    super.initState();
  }

  Widget buildAddressCard(CheckOutAddressModel address) {
    return BlocProvider.value(
      value: _sevaBloc,
      child: BlocListener<SevaBloc, SevaState>(
        listener: (context, state) {
          print("........sevaPreview....$state");
          if (state is BookingSeveState) {
            print("........booked");
            context.pop();
            context.pop();
            context.pop();
            context.pop();
            context
                .push(
              Routes.singleExploreTempleScreen,
              extra: widget.args.sevaContent,
            )
                .then((_) {
              _sevaBloc = SevaBloc(SevaRepositoryImpl())
                ..add(
                  GetAllTempleItemsByTempleIdEvent(
                      widget.args.sevaContent.templeId.toString() ?? ""),
                );
            });
          }
        },
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    spreadRadius: 2,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildLabelWithValue("Name", address.name),
                  12.hGap,
                  buildLabelWithValue("Gotra", address.gotra),
                  12.hGap,
                  buildLabelWithValue("Rashi", address.rashi),
                  12.hGap,
                  buildLabelWithValue("Nakshatra", address.nakshatra),
                  12.hGap,
                ],
              ),
            ),
            8.hGap,
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Align(
                alignment: Alignment.bottomRight,
                child: GestureDetector(
                  onTap: () {
                    context.pop();
                  },
                  child: const Text(
                    "Edit Details",
                    style: TextStyle(
                      color: Color(0xFFA06329),
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildLabelWithValue(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: Color(0xFF2C2C39),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFFC5C5C5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF0D0C11),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  @override
  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Preview',
        titleStyle: style.bold16?.copyWith(
          fontFamily: "CabinetGrotesk",
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 10),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "",
                            // widget.args.temple.templeName!,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                            ),
                          ),
                          12.hGap,
                          const Text(
                            'Seva Details',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    12.hGap,
                    // Seva Card
                    SizedBox(
                      child: ListView.builder(
                        itemCount: 1,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final seva = widget.args.seva;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: Container(
                              width: 343.w,
                              height: 200.h,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Seva",
                                      style: style.bold16?.copyWith(
                                        fontFamily: "CabinetGrotesk",
                                        fontWeight: FontWeight.w700,
                                        color: const Color(0xFF8D8E9F),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          formatCustomDate( widget.args.date) ?? "",
                                          // "Time"
                                          //  '${DateFormat('d MMMM yyyy').format(widget.args.date!)},${widget.args.selectedDay}',

                                          style: const TextStyle(
                                            color: Color(0xFF67687C),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          widget.args.timeSlot,
                                          style: const TextStyle(
                                            color: Color(0xFF9893B1),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    12.hGap,
                                    const DottedLine(),
                                    12.hGap,
                                    Text(
                                      seva.itemName!,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '₹ ${seva.price}',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    // Padding(
                    //   padding: const EdgeInsets.only(right: 8.0),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.end,
                    //     children: [
                    //       GestureDetector(
                    //         onTap: () {
                    //           context.pop();
                    //           context.pop();
                    //         },
                    //         child: const Text(
                    //           'Edit date & time',
                    //           style: TextStyle(
                    //             color: Color(0xFF8C5E26),
                    //             decoration: TextDecoration.underline,
                    //             fontWeight: FontWeight.w500,
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                  ],
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.args.addresses.length,
                itemBuilder: (context, index) {
                  final address = widget.args.addresses[index];
                  return buildAddressCard(address);
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CommonElevatedButton(
          label: appLocalization.submit,
          color: Colors.white,
          width: MediaQuery.of(context).size.width,
          height: 50,
          onPressed: () {
            final rawDate = widget.args.date;
            final date = DateTime.parse(rawDate);
            final formattedDate = DateFormat('yyyy-MM-dd').format(date);
            String raw = widget.args.timeSlot;
            String first = raw.split('-').first.trim();
            DateTime t = DateFormat('HH:mm').parse(first);
            DateTime rounded = DateTime(0, 1, 1, t.hour);
            String apiTime = DateFormat('HH:mm:ss').format(rounded);
            List<Participant> participants =
                widget.args.addresses.map((address) {
              return Participant(
                name: address.name ?? '',
                gotra: address.gotra ?? '',
                rashi: address.rashi ?? '',
                nakshatra: address.nakshatra ?? '',
              );
            }).toList();

            _sevaBloc.add(BookSevaEvent(
                sevaBookingRequest: SevaBookingRequest(
                    sevaId: widget.args.id,
                    participants: participants,
                    sevaDate: formattedDate,
                    startTime: apiTime,
                    countryCode: "+91",
                    phoneNumber: widget.args.phoneNumber)));
          },
        ),
      ),
    );
  }


  String formatCustomDate(String dateString) {
    // Parse the input string to DateTime
    DateTime date = DateTime.parse(dateString);

    // Get day, month, year, and weekday
    String day = date.day.toString();
    String month = DateFormat('MMMM').format(date);
    String year = date.year.toString();
    String weekday = DateFormat('EEEE').format(date);

    // // Determine ordinal suffix (st, nd, rd, th)
    // String suffix;
    // if (day.endsWith('1') && day != '11') {
    //   suffix = 'st';
    // } else if (day.endsWith('2') && day != '12') {
    //   suffix = 'nd';
    // } else if (day.endsWith('3') && day != '13') {
    //   suffix = 'rd';
    // } else {
    //   suffix = 'th';
    // }

    return '$day $month $year, $weekday';
  }

}
