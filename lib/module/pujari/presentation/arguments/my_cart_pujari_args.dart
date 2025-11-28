import '../../data/model/get_pujari_cart.dart';

class MyCartPujariArgs {
  final String pujariName;
  final String imagepath;
  final String selectedPrize;
  final String selectedPreference;
  final GetPujariCart getPujariCart;
  final String dateTime;
  final bool isOnline;
  final String poojaName;

  MyCartPujariArgs(
      {required this.pujariName,
      required this.imagepath,
      required this.selectedPrize,
      required this.selectedPreference,
      required this.getPujariCart,
      required this.dateTime,
      required this.isOnline,
      required this.poojaName});
}
