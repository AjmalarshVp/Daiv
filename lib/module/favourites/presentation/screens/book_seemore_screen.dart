import 'package:daiv/module/favourites/presentation/widgets/book_showmore_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

import '../../../../common_import.dart';
import '../../data/book_model.dart';

class BookSeemoreScreen extends StatefulWidget {
  const BookSeemoreScreen({Key? key}) : super(key: key);

  @override
  _BookSeemoreScreenState createState() => _BookSeemoreScreenState();
}

class _BookSeemoreScreenState extends State<BookSeemoreScreen> {
  List<BookItem> sampleBooks = [
    BookItem(
      imageUrl: "assets/png/sacred.png",
      bookName: "Bhagavad Gita",
      artistName: "Vyasa",
    ),
    BookItem(
      imageUrl: "assets/png/sacred.png",
      bookName: "Ramayana",
      artistName: "Valmiki",
    ),
    BookItem(
      imageUrl: "assets/png/sacred.png",
      bookName: "Vedas",
      artistName: "Vyasa",
    ),
    BookItem(
      imageUrl: "assets/png/sacred.png",
      bookName: "Bhagavad Gita",
      artistName: "Vyasa",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Books'),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              // padding: const EdgeInsets.symmetric(horizontal: 40,vertical: 10),
              padding: const EdgeInsets.only(right: 2,left: 30,top: 40),

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2 ,
                crossAxisSpacing: 25.0,
                mainAxisSpacing: 6.0,
                childAspectRatio: 0.65,
              ),
              itemCount: sampleBooks.length,
              itemBuilder: (context, index) {
                return BookShowmoreWidget(bookItem: sampleBooks[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
