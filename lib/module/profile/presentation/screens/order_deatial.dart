import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import '../../../../config/ui_themes/style/text_style_theme_extension.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/common_widgets/custom_text_widget.dart';
import '../../../../utils/constants/assets_path.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PoojaDetailsPage extends StatefulWidget {
  final List<Map<String, String>>
      statusDetails; // List of status and date pairs

  final String poojariName;
  final String orderid;
  final String item;
  final String poojaName;
  final String experience;
  final String rating;
  final String date;
  final String Time;
  final String categories;
  final String typeofOrder;
  final String poojaLocation;
  final String poojaPrize;
  final String items;
  final String tax;
  final String couponDiscount;
  final String mudrasSaving;
  final String platformFee;
  final String totalAmount;
  final String poojaImage;
  final String poojabio;
  final String status;

  @override
  _PoojaDetailsPageState createState() => _PoojaDetailsPageState();

  PoojaDetailsPage({
    required this.statusDetails,
    required this.item,
    required this.typeofOrder,
    required this.poojariName,
    required this.orderid,
    required this.poojaName,
    required this.poojabio,
    required this.categories,
    required this.status,
    required this.experience,
    required this.rating,
    required this.poojaLocation,
    required this.date,
    required this.Time,
    required this.poojaPrize,
    required this.items,
    required this.tax,
    required this.couponDiscount,
    required this.mudrasSaving,
    required this.platformFee,
    required this.totalAmount,
    required this.poojaImage,
  });
}

class _PoojaDetailsPageState extends State<PoojaDetailsPage> {
  @override
  Widget build(BuildContext context) {
    print("Pooja Name: ${widget.poojaName}");
    print("Poojari Name: ${widget.poojariName}");
    print("Order ID: ${widget.orderid}");
    print("Pooja Bio: ${widget.poojabio}");
    print("Item: ${widget.item}");
    print("Experience: ${widget.experience}");
    print("Rating: ${widget.rating}");
    print("Date: ${widget.date}");
    print("Time: ${widget.Time}");
    print("Categories: ${widget.categories}");
    print("Status: ${widget.status}");
    print("Pooja Location: ${widget.poojaLocation}");
    print("Pooja Prize: ${widget.poojaPrize}");
    print("Items: ${widget.items}");
    print("Tax: ${widget.tax}");
    print("Coupon Discount: ${widget.couponDiscount}");
    print("Mudras Saving: ${widget.mudrasSaving}");
    print("Platform Fee: ${widget.platformFee}");
    print("Total Amount: ${widget.totalAmount}");
    print("Pooja Image: ${widget.poojaImage}");
    print("Type of Order: ${widget.typeofOrder}");

    print("Status Details: ");
    for (var detail in widget.statusDetails) {
      print("Status: ${detail['status']}, Date: ${detail['date']}");
    }

    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final appLocalization = AppLocalizations.of(context)!;


    return CustomScaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: widget.item,
        ),
        body: Container(
          // decoration: const BoxDecoration(
          //   image: DecorationImage(
          //     image: AssetImage(AssetsPath.bg),
          //     fit: BoxFit.fill,
          //   ),
          // ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.typeofOrder == 'Seva')
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              12), // Radius for rounded corners
                          boxShadow: [
                            // BoxShadow(
                            //   color: Colors.black26,
                            //   // blurRadius: 6,
                            //   // offset: Offset(0, 4),
                            // ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                              12), // Ensure the image is clipped to the radius
                          child: Image.asset(
                            AssetsPath.pujari,
                            height: 250,
                            width: 500,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    if (widget.typeofOrder == 'Seva') 20.hGap,
                    if (widget.typeofOrder == 'Seva')
                      TextWidget(
                        textContent: widget.poojaName,
                        tStyle: style.bold18!.copyWith(),
                      ),
                    if (widget.typeofOrder == 'Seva') 10.hGap,
                    if (widget.typeofOrder != 'Seva')
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              AssetsPath.pujari,
                              height: 110,
                              width: 90,
                              fit: BoxFit.cover,
                            ),
                          ),
                          10.wGap,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextWidget(
                                textContent: widget.poojariName,
                                tStyle: style.bold16!.copyWith(
                                  color: Colors.black,
                                ),
                              ),
                              8.hGap,
                              TextWidget(
                                textContent:  '${appLocalization.experience}  ${widget.experience}',
                                tStyle: style.regular13!.copyWith(
                                  color: Colors.grey.shade500,
                                ),
                              ),
                              8.hGap,
                              Row(
                                children: [
                                  TextWidget(
                                    textContent: '${appLocalization.ratings}  ${widget.rating}',
                                    tStyle: style.regular13!.copyWith(
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                  10.wGap,
                                  CustomSvgIcons(
                                    icon: SvgIcons.starIcon,
                                  ),
                                ],
                              ),
                              8.hGap,
                              TextWidget(
                                textContent: '${appLocalization.orderId}  ${widget.orderid}',
                                tStyle: style.regular13!.copyWith(
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    15.hGap,
                    RichText(
                      text: TextSpan(
                        text:   '${appLocalization.date} :  ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 14,
                        ),
                        children: [
                          TextSpan(
                            text: '${widget.date}', // Dynamic value
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    5.hGap,
                    RichText(
                      text: TextSpan(
                        text: '${appLocalization.time} :  ', // Heading text
                        style: TextStyle(
                          fontWeight:
                              FontWeight.bold, // Bold style for the heading
                          color: Colors.black, // Text color
                          fontSize: 14, // Font size
                        ),
                        children: [
                          TextSpan(
                            text: '${widget.Time}', // Dynamic value
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    10.hGap,
                    if (widget.status == 'Cancelled')
                      TextWidget(
                        textContent:   appLocalization.itemCancelledRefund ,
                        tStyle: style.regular15!.copyWith(
                          color: Colors.red,
                        ),
                      ),
                    10.hGap,
                    if (widget.status == 'Cancelled')
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                // Action for the Call container
                                print("Call button clicked");
                              },
                              child: Container(
                                height: 60, // Fixed height
                                decoration: BoxDecoration(
                                  color: Colors.white, // Background color
                                  borderRadius: BorderRadius.circular(
                                      10), // Rounded corners
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey
                                          .withOpacity(0.5), // Shadow color
                                      spreadRadius: 2,
                                      blurRadius: 5,
                                      offset:
                                          Offset(0, 3), // Position of shadow
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center, // Center the text
                                child: TextWidget(
                                  textContent:  appLocalization.rateUs  ,
                                  tStyle: style.light15!.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          10.wGap,
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                // Action for the Message container
                                print("Message button clicked");
                              },
                              child: Container(
                                height: 60, // Fixed height
                                decoration: BoxDecoration(
                                  color: Colors.white, // Background color
                                  borderRadius: BorderRadius.circular(
                                      10), // Rounded corners
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey
                                          .withOpacity(0.5), // Shadow color
                                      spreadRadius: 2,
                                      blurRadius: 5,
                                      offset:
                                          Offset(0, 3), // Position of shadow
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center, // Center the text
                                child: TextWidget(
                                  textContent:  appLocalization.chatWithUs,
                                  tStyle: style.light15!.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    if (widget.status != 'Cancelled')
                      TextWidget(
                        textContent:   appLocalization.pujaPurpose,
                        tStyle: style.bold22!.copyWith(
                          color: Colors.black,
                        ),
                      ),
                    10.hGap,
                    if (widget.status != 'Cancelled')
                      Container(
                        height: 40,
                        width: 200,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFFFFFFFF),
                              Color(0x1E1E1E00),
                              Color(0xFFFFFFFF),
                              Color(0x1E1E1E00),
                              Color(0x1E1E1E00)
                            ], // Gradient colors
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(
                            2,
                          ), // Inner spacing for the gradient border
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white, // Inner container color
                            ),
                            child: Center(
                              child: TextWidget(
                                textContent: widget.poojaName,
                                tStyle: style.light14!.copyWith(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    10.hGap,
                    if (widget.status != 'Cancelled')
                      TextWidget(
                        textContent: ' ${widget.poojabio}',
                        tStyle: style.regular14!.copyWith(
                          color: Colors.grey.shade500,
                        ),
                        tAlign: TextAlign.start,
                      ),
                    10.hGap,
                    if (widget.status != 'Cancelled')
                      TextWidget(
                        textContent:  appLocalization.pujaSamagri,
                        tStyle: style.bold22!.copyWith(
                          color: Colors.black,
                        ),
                      ),
                    if (widget.status != 'Cancelled')
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.shade100,
                        ),
                        child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  textContent:  appLocalization.downloadSamagriList,
                                  tStyle: style.light15!.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                                CustomSvgIcons(
                                  icon: SvgIcons.downloadicon,
                                  height: 25,
                                  width: 25,
                                ),
                              ],
                            )),
                      ),
                    if (!(widget.status != 'Cancelled' &&
                            widget.item == 'Booked Poojari' ||
                        widget.status == 'Cancelled' ||
                        widget.typeofOrder == 'Booked Poojar'))
                      Theme(
                        data: ThemeData(
                          colorScheme: ColorScheme.light(
                              primary:
                                  Colors.green), // Tick icon background color
                        ),
                        child: Stepper(
                          physics: ClampingScrollPhysics(),
                          currentStep: widget.statusDetails.length -
                              1, // Last step as the current
                          controlsBuilder: (context, details) =>
                              const SizedBox.shrink(), // Remove Next/Back buttons
                          steps: widget.statusDetails.map((detail) {
                            bool hasDate = detail['date'] != null &&
                                detail['date']!.isNotEmpty;
                            return Step(
                              title: TextWidget(
                                textContent: detail['status']!,
                                tStyle: style.bold16!.copyWith(
                                  color: hasDate ? Colors.black : Colors.grey,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              subtitle: TextWidget(
                                textContent: hasDate ? detail['date']! : "",
                                tStyle: style.lightGrey10!.copyWith(
                                  color: hasDate ? Colors.grey : Colors.grey,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              content: SizedBox
                                  .shrink(), // No additional content for each step
                              isActive:
                                  hasDate, // Set isActive based on date availability
                              state: hasDate
                                  ? StepState
                                      .complete // Completed state if date is available
                                  : StepState
                                      .disabled, // Disabled state if no date
                            );
                          }).toList(),
                        ),
                      ),
                    if (widget.typeofOrder == 'Seva')
                      TextWidget(
                        textContent:  appLocalization.sevaDetails ,
                        tStyle: style.bold22!.copyWith(
                          color: Colors.black,
                        ),
                      ),
                    if (widget.typeofOrder != 'Seva')
                      TextWidget(
                        textContent:  appLocalization.location,
                        tStyle: style.semiBold20?.copyWith(
                          color: Colors.black,
                        ) ?? const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white, // Background color
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: TextWidget(
                          tAlign: TextAlign.start,
                          textContent: widget.poojaLocation,
                          tStyle: style.light15!.copyWith(
                            color: Colors.black,
                          ),
                          overFlow: TextOverflow
                              .visible, // Ensures the text is visible if it overflows
                        ),
                      ),
                    ),
                    20.hGap,
                    if (widget.status != 'Cancelled')
                      Row(
                        children: [
                          5.wGap,
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                // Action for the Call container
                                print("Call button clicked");
                              },
                              child: Container(
                                height: 35, // Fixed height
                                decoration: BoxDecoration(
                                  color: Colors.white, // Background color
                                  borderRadius: BorderRadius.circular(
                                      10), // Rounded corners
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey
                                          .withOpacity(0.5), // Shadow color
                                      spreadRadius: 2,
                                      blurRadius: 5,
                                      offset:
                                          Offset(0, 3), // Position of shadow
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center, // Center the text
                                child: TextWidget(
                                  textContent:  appLocalization.rateUs,
                                  tStyle: style.light15!.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          10.wGap,
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                // Action for the Message container
                                print("Message button clicked");
                              },
                              child: Container(
                                height: 35, // Fixed height
                                decoration: BoxDecoration(
                                  color: Colors.white, // Background color
                                  borderRadius: BorderRadius.circular(
                                      10), // Rounded corners
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey
                                          .withOpacity(0.5), // Shadow color
                                      spreadRadius: 2,
                                      blurRadius: 5,
                                      offset:
                                          Offset(0, 3), // Position of shadow
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center, // Center the text
                                child: TextWidget(
                                  textContent:  appLocalization.chatWithUs,
                                  tStyle: style.light15!.copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          5.wGap,
                        ],
                      ),
                    20.hGap,
                    TextWidget(
                      textContent:  appLocalization.billing,
                      tStyle: style.bold22!.copyWith(
                        color: Colors.black,
                      ),
                    ),
                    20.hGap,
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFFFFFFF),
                            Color(0x1E1E1E00),
                            Color(0xFFFFFFFF),
                            Color(0x1E1E1E00),
                            Color(0x1E1E1E00)
                          ], // Gradient colors
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(
                            2), // Inner spacing for the gradient border
                        child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white, // Inner container color
                            ),
                            child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15.w),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        10.hGap,
                                        TextWidget(
                                          textContent:  appLocalization.pujariPrice,
                                          tStyle: style.light14!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                        10.hGap,
                                        TextWidget(
                                          textContent:  appLocalization.poojaItems,
                                          tStyle: style.light14!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                        10.hGap,
                                        TextWidget(
                                          textContent: appLocalization.tax,
                                          tStyle: style.light14!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                        10.hGap,
                                        TextWidget(
                                          textContent: appLocalization.total,
                                          tStyle: style.bold14!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                        10.hGap,
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        10.hGap,
                                        TextWidget(
                                          textContent: '₹ ${widget.poojaPrize}',
                                          tStyle: style.light14!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                        10.hGap,
                                        TextWidget(
                                          textContent: '₹ ${widget.items}',
                                          tStyle: style.light14!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                        10.hGap,
                                        TextWidget(
                                          textContent: '₹ ${widget.tax}',
                                          tStyle: style.light14!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                        10.hGap,
                                        TextWidget(
                                          textContent:
                                              '₹ ${widget.totalAmount}',
                                          tStyle: style.bold14!.copyWith(
                                            color: Colors.black,
                                          ),
                                        ),
                                        10.hGap,
                                      ],
                                    )
                                  ],
                                ))),
                      ),
                    ),
                    20.hGap,
                    CommonElevatedButton(
                      label: appLocalization.downloadReceipt,
                      labelTStyle: style.bold16?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    20.hGap,
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
