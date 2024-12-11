import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';

import '../../../../utils/constants/assets_path.dart'; // Ensure this import exists for assets
import '../widgets/book_list_widget.dart';
import 'arguments/books_list_screen_args.dart';

class BooksListScreen extends StatefulWidget {
  BooksListScreen({super.key, required this.args});

  final BooksListScreenArgs args;

  @override
  _BooksListScreenState createState() => _BooksListScreenState();
}

class _BooksListScreenState extends State<BooksListScreen> {
  final List<Map<String, String>> books = [
    {"title": "Bhagavad Gita", "author": "Vyasa", "image": AssetsPath.sacred},
    {"title": "Ramayana", "author": "Valmiki", "image": AssetsPath.indra},
    {"title": "Vedas", "author": "Vyasa", "image": AssetsPath.vedaa},
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.categoryName,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              runSpacing: 25.0,
              children: books.map((book) {
                return BookListWidget(
                  title: book['title'] ?? '',
                  author: book['author'] ?? '',
                  image: book['image'] ?? '',
                  bookName: book['title'] ?? '',
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
