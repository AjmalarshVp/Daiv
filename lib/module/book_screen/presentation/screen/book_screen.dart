import 'package:daiv/module/book_screen/presentation/widgets/book_widget.dart';
import 'package:daiv/module/book_screen/presentation/widgets/rituals_widget.dart';
import 'package:daiv/module/book_screen/presentation/widgets/sacred_book.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:flutter/material.dart';

class Books extends StatefulWidget {
  const Books({super.key});

  @override
  State<Books> createState() => _BooksState();
}

class _BooksState extends State<Books> {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Books',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 2.0, vertical: 3.0),
                child: BookBannerWidget(),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 2.0,
                    vertical: 3.0), // Reduced horizontal padding
                child: sacredbook(),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 2.0, vertical: 6.0),
                child: ritual(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
