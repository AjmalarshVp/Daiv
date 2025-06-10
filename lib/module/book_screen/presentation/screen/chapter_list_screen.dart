import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/book_screen/domain/book_repository_impl.dart';
import 'package:daiv/module/book_screen/presentation/bloc/books_bloc.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/book_read_screen_args.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/chapter_list_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_scaffold.dart';

class ChapterListScreen extends StatefulWidget {
  const ChapterListScreen({super.key, required this.args});

  final ChapterScreenArgs args;

  @override
  State<ChapterListScreen> createState() => _BookIndexScreenState();
}

class _BookIndexScreenState extends State<ChapterListScreen> {
  final ValueNotifier<num> continueChapter = ValueNotifier(-1);

  @override
  void initState() {
    super.initState();
    continueChapter.value = widget.args.continueChapter ?? -1;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalizations = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.bookName,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(appLocalizations.tableOfContent, style: style.bold16),
              20.hGap,
              BlocProvider(
                create: (context) => BooksBloc(BookRepositoryImpl())
                  ..add(
                    GetChaptersOfBookEvent(
                      widget.args.bookId,
                    ),
                  ),
                child: BlocBuilder<BooksBloc, BooksState>(
                  builder: (context, state) {
                    if (state is BookChaptersLoadedState) {
                      final data = state.bookChapter.chapters;
                      return Expanded(
                        child: ListView.separated(
                          itemCount: data.length,
                          shrinkWrap: true,
                          separatorBuilder: (ctx, idx) => 15.hGap,
                          itemBuilder: (ctx, idx) => GestureDetector(
                            onTap: () {
                              context.read<BooksBloc>().add(
                                    AddToContinueReadingEvent(
                                      bookId: widget.args.bookId,
                                      chapterId: data[idx].chapterId.toString(),
                                      resumeContent: ' ',
                                    ),
                                  );
                              context
                                  .push(
                                Routes.bookReadScreen,
                                extra: BookReadScreenArgs(
                                  bookName: widget.args.bookName ?? '',
                                  chapter: data[idx],
                                ),
                              )
                                  .then((_) {
                                continueChapter.value =
                                    data[idx].chapterId ?? -1;
                              });
                            },
                            child: Container(
                              width: double.maxFinite,
                              height: 65,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: Colors.grey,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Chapter ${data[idx].chapterNumber.toString().padLeft(2, '0')}',
                                        style: style.bold14,
                                      ),
                                      ValueListenableBuilder(
                                          valueListenable: continueChapter,
                                          builder: (context, value, _) {
                                            if (data[idx].chapterId == value) {
                                              return Container(
                                                decoration: const BoxDecoration(
                                                    border: Border(
                                                        bottom: BorderSide(
                                                  color: Color(0xff8C5E26),
                                                  width: 1.2,
                                                ))),
                                                child: TextWidget(
                                                  textContent: appLocalizations
                                                      .continueReading,
                                                  tStyle:
                                                      style.medium14!.copyWith(
                                                    height: 1.2,
                                                    color:
                                                        const Color(0xff8C5E26),
                                                  ),
                                                ),
                                              );
                                            }
                                            return 0.hGap;
                                          }),
                                    ],
                                  ),
                                  Text(
                                    data[idx].chapterName ?? '',
                                    style: style.regular13?.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
