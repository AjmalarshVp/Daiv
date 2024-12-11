import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';
import '../widgets/chapter_list_widget.dart';

class ChapterListScreen extends StatefulWidget {
  const ChapterListScreen({super.key});

  @override
  State<ChapterListScreen> createState() => _BookIndexScreenState();
}

class _BookIndexScreenState extends State<ChapterListScreen> {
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
