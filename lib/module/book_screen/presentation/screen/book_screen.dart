import 'package:daiv/module/book_screen/presentation/widgets/book_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';

class Books extends StatefulWidget {
  const Books({super.key});

  @override
  State<Books> createState() => _BooksState();
}

class _BooksState extends State<Books> {
  final List<String> categories = [
    'Mythological stories of India',
    'Sacred books',
    'Rituals and Puja'
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Books',
      ),
      body: SafeArea(
        child: ListView.builder(
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return BookBannerWidget(categoryName: categories[index]);
            }),
      ),
    );
  }
}
