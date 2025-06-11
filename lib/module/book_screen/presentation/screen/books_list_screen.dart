import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';

import '../widgets/book_list_widget.dart';
import 'arguments/books_list_screen_args.dart';

class BooksListScreen extends StatefulWidget {
  const BooksListScreen({super.key, required this.args});

  final BooksListScreenArgs args;

  @override
  _BooksListScreenState createState() => _BooksListScreenState();
}

class _BooksListScreenState extends State<BooksListScreen> {
  List<bool> favList = [];

  @override
  void initState() {
    super.initState();
    favList = List<bool>.filled(widget.args.bookPreview.length, false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.categoryName,
        titleStyle: style.bold16?.copyWith(
          fontFamily: "CabinetGrotesk",
        ),
        favIcon: true,
        notificationIcon: true,
        cartIcon: false,
        searchIcon: false,
      ),
      body: SafeArea(
        child: widget.args.bookPreview.isNotEmpty
            ? SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    runSpacing: 15,
                    spacing: 15,
                    children:
                        List.generate(widget.args.bookPreview.length, (idx) {
                      return BookListWidget(
                        book: widget.args.bookPreview[idx],
                      );
                    }).toList(),
                  ),
                ),
              )
            : const Center(
                child: Text(
                  'No books available',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
      ),
    );
  }
}
