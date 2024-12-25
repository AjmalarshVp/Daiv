import 'package:daiv/module/favourites/presentation/widgets/book_showmore_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/pujari_showmore_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

import '../../../../common_import.dart';
import '../../data/book_model.dart';
import '../../data/product_model.dart';
import '../../data/pujari_model.dart';
import '../widgets/product_showmore_widget.dart';

class PujariSeemoreScreen extends StatefulWidget {
  const PujariSeemoreScreen({Key? key}) : super(key: key);

  @override
  _PujariSeemoreScreenState createState() => _PujariSeemoreScreenState();
}

class _PujariSeemoreScreenState extends State<PujariSeemoreScreen> {
  final List<PujariModel>pujari = [
    PujariModel(
        imageUrl: "assets/png/pujari_1.png",
        pujariName: "Ramkishan ji",
        price: 1999,
        experience: 8,
        location: 'Bangalore'
    ),
    PujariModel(
        imageUrl: "assets/png/pujari_2.png",
        pujariName: "Kishan ji",
        price: 1999,
        experience: 8,
        location: 'Bangalore'
    ),
    PujariModel(
        imageUrl: "assets/png/pujari_1.png",
        pujariName: "Ramkishan ji",
        price: 1999,
        experience: 8,
        location: 'Bangalore'
    ),

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Product'),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              // padding: const EdgeInsets.symmetric(horizontal: 40,vertical: 10),
              padding: const EdgeInsets.only(right: 2,left: 30,top: 30),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2 ,
                crossAxisSpacing: 0.15,
                mainAxisSpacing: 8.0,
                childAspectRatio: 0.65,
              ),
              itemCount: pujari.length,
              itemBuilder: (context, index) {
                return PujariShowmoreWidget(pujariList: pujari[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
