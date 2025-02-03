import 'package:daiv/module/book_screen/data/book_preview_model.dart';
import 'package:daiv/module/book_screen/domain/book_repository_impl.dart';
import 'package:daiv/module/book_screen/presentation/bloc/books_bloc.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/chapter_list_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../utils/constants/routes_name.dart';

class AboutBookScreen extends StatefulWidget {
  const AboutBookScreen({required this.book, super.key});

  final BooksResponse book;

  @override
  State<AboutBookScreen> createState() => _BookreadState();
}

class _BookreadState extends State<AboutBookScreen> {
  bool hasStartedReading = false;
  bool _isSharing = false;

  @override
  void initState() {
    super.initState();
    if (widget.book.continueChapter != null) {
      hasStartedReading = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.book.bookName ?? '',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () async {
                  if (_isSharing) return;
                  setState(() {
                    _isSharing = true;
                  });

                  try {
                    await Share.share(appLocalizations.bookShareTemplates);
                  } finally {
                    setState(() {
                      _isSharing = false;
                    });
                  }
                },
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: CustomSvgIcons(
                    icon: SvgIcons.shareIcon,
                    color: Colors.grey,
                  ),
                ),
              ),
              BlocProvider(
                create: (context) => BooksBloc(BookRepositoryImpl())
                  ..add(GetAboutBookEvent(widget.book.bookId.toString())),
                child: BlocBuilder<BooksBloc, BooksState>(
                  builder: (context, state) {
                    if (state is AboutBookLoadedState) {
                      return Image.network(
                        state.aboutBook.coverImageUrl ?? '',
                        width: 126,
                        height: 180,
                        fit: BoxFit.cover,
                      );
                    }
                    return const Center(child: CircularProgressIndicator());
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text(
                widget.book.bookName ?? '',
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Text(
                widget.book.authorName ?? '',
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              CommonElevatedButton(
                shadow: true,
                onPressed: () {
                  context
                      .push(
                    Routes.chapterListScreen,
                    extra: ChapterScreenArgs(
                        bookName: widget.book.bookName ?? '',
                        bookId: widget.book.bookId.toString(),
                        continueChapter: widget.book.continueChapter),
                  )
                      .then((_) {
                    if (mounted) {
                      setState(() {
                        hasStartedReading = true;
                      });
                    }
                  });
                },
                label: hasStartedReading
                    ? appLocalizations.resumeReading
                    : appLocalizations.startReading,
              ),
              20.hGap,
               Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  appLocalizations.aboutBook,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              10.hGap,
              BlocProvider(
                create: (context) => BooksBloc(BookRepositoryImpl())
                  ..add(GetAboutBookEvent(widget.book.bookId.toString())),
                child: BlocBuilder<BooksBloc, BooksState>(
                  builder: (context, state) {
                    if (state is AboutBookLoadedState) {
                      return Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          state.aboutBook.about ?? '',
                          textAlign: TextAlign.left,
                        ),
                      );
                    }
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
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
