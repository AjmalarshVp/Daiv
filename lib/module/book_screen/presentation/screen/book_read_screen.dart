import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/book_screen/domain/book_repository_impl.dart';
import 'package:daiv/module/book_screen/presentation/bloc/books_bloc.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/book_read_screen_args.dart';
import 'package:daiv/module/book_screen/presentation/screen/service/page_separator_service.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../utils/common_widgets/custom_scaffold.dart';

class BookReadScreen extends StatefulWidget {
  const BookReadScreen({super.key, required this.args});
  final BookReadScreenArgs args;
  @override
  State<BookReadScreen> createState() => _BookReadScreenState();
}

class _BookReadScreenState extends State<BookReadScreen> {
  final _fontSize = ValueNotifier<int>(15);
  String _chapterContent = '';
  final List<String> _pages = <String>[];
  final _pageController = PageController();
  int currentPage = 1;
  bool isSpeaking = false;

  final FlutterTts flutterTts = FlutterTts();

  @override
  void dispose() {
    super.dispose();
    flutterTts.stop();
  }

  Future<void> _speak(String text) async {
    if (text.isNotEmpty) {
      if (!isSpeaking) {
        await flutterTts.setLanguage("en-US");
        await flutterTts.setPitch(1.0);
        await flutterTts.setSpeechRate(0.5);
        flutterTts.speak(text).then((v) {
          isSpeaking = true;
        });
      } else {
        flutterTts.pause().then((v) {
          isSpeaking = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    currentPage = 1;
    _pageController.addListener(() {
      setState(() {
        currentPage = _pageController.page!.toInt() + 1;
      });
    });
  }

  void _splitTextIntoPages() {
    final renderBox = context.findRenderObject() as RenderBox;
    final screenWidth = renderBox.size.width;
    final screenHeight = renderBox.size.height - 410;
    final textStyle =
        Theme.of(context).extension<TextStyleThemeExtension>()!.regular14!;

    final TextPainter textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );
    final List<String> words = _chapterContent.split(' ');

    String currentPage = '';
    _pages.clear();

    for (var word in words) {
      final testPage = currentPage.isEmpty ? word : '$currentPage $word';
      textPainter.text = TextSpan(text: testPage, style: textStyle);
      textPainter.layout(maxWidth: screenWidth);
      if (textPainter.height > screenHeight) {
        _pages.add(currentPage);
        currentPage = word;
      } else {
        currentPage = testPage;
      }
    }

    if (currentPage.isNotEmpty) {
      _pages.add(currentPage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => BooksBloc(BookRepositoryImpl())
        ..add(
          GetBookContentEvent(widget.args.chapter.chapterId.toString()),
        ),
      child: CustomScaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Text(
            widget.args.bookName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: GestureDetector(
                onTap: () {
                  _speak(_pages[currentPage - 1]);
                },
                child: SvgPicture.asset(
                  SvgIcons.calender,
                  height: 24,
                  width: 24,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: GestureDetector(
                onTap: () => _showOptions(context, appLocalizations),
                child: SvgPicture.asset(
                  SvgIcons.alphabet,
                  height: 24,
                  width: 24,
                ),
              ),
            ),
          ],
        ),
        body: BlocConsumer<BooksBloc, BooksState>(
          listener: (context, state) {
            if (state is BookContentLoadedState) {
              _chapterContent = state.bookContent.chapterContent ?? '';
              _pages.clear();
              final res = PageDistribution(
                style: style.regular14!,
                text: _chapterContent,
                width: MediaQuery.sizeOf(context).width,
                height: MediaQuery.sizeOf(context).height - 150,
              );
              _pages.addAll(res.paginate());
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ValueListenableBuilder<int>(
                  valueListenable: _fontSize,
                  builder: (context, fontSize, child) {
                    return _pages.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : Column(
                            children: [
                              Expanded(
                                child: PageView.builder(
                                  controller: _pageController,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: _pages.length,
                                  itemBuilder: (ctx, idx) => Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Ch:${widget.args.chapter.chapterNumber.toString().padLeft(2, '0')} - ${widget.args.chapter.chapterName}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF8C5E26),
                                          fontSize: 20,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Expanded(
                                        child: Text(
                                          _pages[idx],
                                          textAlign: TextAlign.justify,
                                          style: TextStyle(
                                            fontSize: fontSize.toDouble(),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      if (currentPage > 1) {
                                        _pageController.previousPage(
                                            duration: const Duration(
                                                milliseconds: 500),
                                            curve: Curves.easeIn);
                                      }
                                    },
                                    child: Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                        border: Border.all(
                                          color: theme.disabledColor,
                                        ),
                                      ),
                                      child: Icon(
                                        CupertinoIcons.back,
                                        color: currentPage == 1
                                            ? theme.disabledColor
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        appLocalizations.page,
                                        style: style.regular12?.copyWith(
                                          color: theme.disabledColor,
                                        ),
                                      ),
                                      // if (_pageController.positions.isNotEmpty)
                                      Row(
                                        children: [
                                          Text('$currentPage'),
                                          Text(
                                            '/',
                                            style: style.regular14?.copyWith(
                                              color: theme.disabledColor,
                                            ),
                                          ),
                                          Text(
                                            '${_pages.length}',
                                            style: style.regular14?.copyWith(
                                              color: theme.disabledColor,
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      if (currentPage < _pages.length) {
                                        _pageController.nextPage(
                                            duration: const Duration(
                                                milliseconds: 400),
                                            curve: Curves.easeIn);
                                      }
                                    },
                                    child: Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                        border: Border.all(
                                          color: theme.disabledColor,
                                        ),
                                      ),
                                      child: Icon(
                                        CupertinoIcons.forward,
                                        color: currentPage == _pages.length
                                            ? theme.disabledColor
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showOptions(BuildContext context, AppLocalizations appLocalizations) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 2.0,
              width: 50.0,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(5.0),
              ),
              margin: const EdgeInsets.only(bottom: 16.0),
            ),
            ListTile(
              title: Text(appLocalizations.chooseTextSize),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Divider(
                color: Colors.grey,
                thickness: 1.0,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Align(
                alignment: Alignment.centerLeft, // Align text to the start
                child: Text(
                  '${appLocalizations.fontSize}:',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    _fontSize.value = _fontSize.value - 2; // Decrease font size
                  },
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        SvgIcons.boxalphabet,
                        width: 40,
                        height: 40,
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        appLocalizations.small,
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    _fontSize.value = 15;
                  },
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        SvgIcons.boxalphabet,
                        width: 40,
                        height: 40,
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        appLocalizations.medium,
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    _fontSize.value = _fontSize.value + 2; // Decrease font size
                  },
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        SvgIcons.boxalphabet,
                        width: 40,
                        height: 40,
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        appLocalizations.large,
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
