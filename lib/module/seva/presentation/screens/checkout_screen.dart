import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva/data/new_details_screen_args.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';

import '../../../../common_import.dart';
import '../../../../utils/common_widgets/custom_button.dart';
import '../../data/donationcard_model.dart';
import '../widgets/customdonationcard_widget.dart';
import '../widgets/hundi_widget.dart';
import '../widgets/paymentdetails_widget.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key, required this.checkoutScreenArgs});
  final CheckoutScreenArgs checkoutScreenArgs;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

final donations = [
  DonationCardModel(
    name: 'Donation',
    title: 'Anna Daanam',
    amount: '2000',
    onAddMore: () {},
  ),
  DonationCardModel(
    name: 'Prasadham',
    title: 'Ladoo 1 Kg',
    amount: '800',
    onAddMore: () {},
    onFillDetails: () {},
  ),
  DonationCardModel(
    name: 'Seva',
    title: 'Archana Seva',
    amount: '800',
    onAddMore: () {},
    onFillDetails: () {},
  ),
];

class _CheckoutScreenState extends State<CheckoutScreen> {
  String redeemMudrasSelected = '';
  String pettyAmount = '';
  int totalAmount = 0;

  void updateTotalAmount(int newTotalAmount) {
    setState(() {
      totalAmount = newTotalAmount;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return CustomScaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Checkout'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Meenakshi Amman Temple',
                  style: style.bold14?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: donations.length,
                itemBuilder: (context, index) {
                  return CustomDonationWidget(donation: donations[index]);
                },
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: PaymentDetailsWidget(
                  donations: donations,
                  redeemMudrasSelected: redeemMudrasSelected,
                  pettyAmount: pettyAmount,
                  onTotalAmountCalculated: updateTotalAmount,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16.0),
                child: HundiWidget(
                  onRedeemMudrasSelected: (String selected) {
                    setState(() {
                      redeemMudrasSelected = selected;
                    });
                  },
                  onPettyAmountEntered: (String selected) {
                    setState(() {
                      pettyAmount = selected;
                    });
                  },
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 70,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Color(0xFFDFE2E8),
              width: 1.0,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 6.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        '₹ $totalAmount',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CommonElevatedButton(
                  label: 'Check Out',
                  color: Colors.white,
                  width: 200,
                  height: 55,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CheckoutScreenArgs {
  final NewDetailsScreenArgs newDetailsScreenArgs;
  final List<CheckOutAddressModel> addresses;
  final String address;
  final String number;

  CheckoutScreenArgs({
    required this.newDetailsScreenArgs,
    required this.addresses,
    required this.address,
    required this.number,
  });
}
