import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../widgets/chapter_list_widget.dart';

class BookIndexScreen extends StatefulWidget {
  const BookIndexScreen({super.key});

  @override
  State<BookIndexScreen> createState() => _BookIndexScreenState();
}

class _BookIndexScreenState extends State<BookIndexScreen> {
  // List of chapters to display dynamically
  final List<Map<String, String>> chapters = [
    {'chapterNumber': '01', 'chapterTitle': 'The Melancholy of Arjuna'},
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Book Index',
      ),
      body: ListView.builder(
        itemCount: chapters.length,
        itemBuilder: (context, index) {
          final chapter = chapters[index];
          return BookIndexWidget(
            chapterNumber: int.parse(chapter['chapterNumber']!),
            chapterTitle: chapter['chapterTitle']!,
          );
        },
      ),
    );
  }
}
