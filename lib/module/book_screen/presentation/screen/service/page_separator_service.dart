import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PageDistribution {
  final TextStyle style;
  final double height;
  final double width;
  final String text;

  const PageDistribution({
    required this.style,
    required this.height,
    required this.width,
    required this.text,
  });

  List<String> paginate() {
    final List<String> pageTexts = [];

    double h = height - 275;
    pageTexts.clear();

    final textSpan = TextSpan(
      text: text,
      style: style,
    );
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(
      minWidth: 0,
      maxWidth: width,
    );

    List<LineMetrics> lines = textPainter.computeLineMetrics();
    double currentPageBottom = h;
    int currentPageStartIndex = 0;
    int currentPageEndIndex = 0;
    int chapLen = 0;

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];

      final left = line.left;
      final top = line.baseline - line.ascent;
      final bottom = line.baseline + line.descent;

      if (currentPageBottom < bottom) {
        currentPageEndIndex =
            textPainter.getPositionForOffset(Offset(left, top)).offset;

        final pageText =
            text.substring(currentPageStartIndex, (currentPageEndIndex));

        var chap = chapterSeparator(pageText);
        List<String> chapContent = chap["page"] as List<String>;
        int chapNum = chap['chapNum'];

        if (!isImage(chapContent.last) && chapNum > 1) {
          chapLen = chapContent.last.length;
          chapContent.removeLast();
        }

        pageTexts.addAll(chapContent);

        currentPageStartIndex = (currentPageEndIndex - chapLen);
        chapLen = 0;
        currentPageBottom = top + h;
      }
    }

    final lastPageText = text.substring(currentPageStartIndex);
    pageTexts.addAll(imageSeparator(lastPageText));

    // for (int i = 0; i < pageTexts.length; i++) {
    //   print(pageTexts[i]);
    // }

    return pageTexts;
  }

  Map<String, dynamic> chapterSeparator(String text) {
    int i = 0;
    int start = 0;
    List<String> chaps = [];
    List<String> img = [];
    String? matchWord = '';
    RegExp regExp = RegExp(r"<ch>.*?<ch>");
    if (!regExp.hasMatch(text)) {
      return {
        "page": [text],
        "chapNum": i
      };
    } else {
      for (RegExpMatch match in regExp.allMatches(text)) {
        if (match.start > start) {
          if (start == 0) {
            chaps.add(text.substring(start, match.start));
            start = match.end;
            matchWord = match.group(0);
            i++;
          } else {
            chaps.add('$matchWord${text.substring(start, match.start)}');
            matchWord = match.group(0);
            start = match.end;
            i++;
          }
        }
      }
      chaps.add('$matchWord${text.substring(start)}');
      for (var element in chaps) {
        img.addAll(imageSeparator(element));
      }
    }

    return {"page": img, "chapNum": i};
  }

  List<String> imageSeparator(String text) {
    RegExp regExp = RegExp(r"#.*?#");
    if (!regExp.hasMatch(text)) {
      return [text];
    } else {
      // Split the text based on the regex pattern without removing the matches
      List<String> parts = [];
      int start = 0;

      for (RegExpMatch match in regExp.allMatches(text)) {
        if (match.start > start) {
          if (text.substring(start, match.start).trim().isNotEmpty) {
            parts.add(text.substring(start, match.start));
          }
        }
        if (match.group(0) != '#null#') {
          parts.add(match.group(0)!); // Add the matched pattern
        }
        start = match.end;
      }

      if (start < text.length) {
        parts.add(text.substring(start));
      }
      return parts;
    }
  }

  bool isImage(String imgPath) {
    if (imgPath.isNotEmpty && !imgPath.contains('null')) {
      RegExp regExp = RegExp(r"#(.*?)#");
      RegExpMatch? match = regExp.firstMatch(imgPath);
      if (match != null) {
        String? extractedText = match.group(1);
        if (extractedText!.isNotEmpty) {
          return true;
        }
      }
    }
    return false;
  }
}
