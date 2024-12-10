import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../widgets/book_widget.dart';
import '../widgets/rituals_widget.dart';
import '../widgets/sacred_book.dart';
import 'appbar.dart';

class Books extends StatefulWidget {
  const Books({super.key});

  @override
  State<Books> createState() => _BooksState();
}

class _BooksState extends State<Books> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Books App',
      theme: ThemeData(
        // primarySwatch: Colors.teal,
      ),
      home: Scaffold(
        appBar: commonAppBar(
          'Books',
              () {
            Navigator.pop(context); // Navigate back when the back button is pressed
          },
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 3.0),
                child: BookBannerWidget(),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 3.0), // Reduced horizontal padding
                child: sacredbook(),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 6.0),
                child: ritual(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
