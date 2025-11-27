import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/book_screen/data/book_category_model.dart';
import 'package:daiv/module/book_screen/data/book_continue_read_model.dart';
import 'package:daiv/module/book_screen/data/book_preview_model.dart';
import 'package:daiv/module/book_screen/domain/book_repository_impl.dart';
import 'package:daiv/module/book_screen/presentation/bloc/books_bloc.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/books_list_screen_args.dart';
import 'package:daiv/module/book_screen/presentation/widgets/book_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Books extends StatefulWidget {
  const Books({super.key});

  @override
  State<Books> createState() => _BooksState();
}

class _BooksState extends State<Books> {
  BookCategoryModel? bookCategories;
  BookPreviewModel? bookPreviews;
  bool isLoading = false;
  Map<int, BookPreviewModel> booksByCategory = {};
  BookContinueReadModel? continueReadBooks;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => BooksBloc(BookRepositoryImpl())
        ..add(GetAllBooksCategoriesEvent())
        ..add(GetContinueReadBooksEvent()),
      child: CustomScaffold(
        appBar: CustomAppBar(
          title: appLocalizations.books,
          titleStyle: style.bold16?.copyWith(
            fontFamily: "CabinetGrotesk",
            fontWeight: FontWeight.w500,
          ),
          searchIcon: false,
          notificationIcon: true,
          favIcon: true,
        ),
        body: BlocConsumer<BooksBloc, BooksState>(
          listener: (context, state) {
            if (state is BooksLoadingState) {
              isLoading = true;
            }
            if (state is BookCategoriesLoadedState) {
              bookCategories = state.categories;
              isLoading = false;
              context
                  .read<BooksBloc>()
                  .add(GetBookPreviewByIdEvent(state.categories.content));
            }
            if (state is BookCategoriesErrorLoadingState) {
              isLoading = false;
            }
            if (state is BookPreviewByIdLoadedState) {
              isLoading = false;
              booksByCategory = state.booksByCategory;
            }
            if (state is ContinueReadBooksFetchedState) {
              continueReadBooks = state.continueReadBooks;
            }
          },
          builder: (context, state) {
            if (isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (bookCategories != null) {
              final categoryList = bookCategories?.content ?? <Content>[];
              return Padding(
                padding: EdgeInsets.only(left: 8.w),
                child: SafeArea(
                  child: ListView(
                    children: [
                      Visibility(
                        visible: continueReadBooks != null,
                        child: Transform.translate(
                          offset: Offset(-8.w, 0),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      AssetsPath.diyaImage,
                                      height: 20,
                                      width: 20,
                                      fit: BoxFit.cover,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      appLocalizations.continueReading,
                                      style: style.bold16,
                                    ),
                                  ],
                                ),
                                10.hGap,
                                if (continueReadBooks
                                        ?.continueReadingResponses.isNotEmpty ??
                                    false)
                                  SizedBox(
                                    height: size.height * 0.16,
                                    child: ListView.separated(
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      itemCount: continueReadBooks!
                                          .continueReadingResponses.length,
                                      itemBuilder: (ctx, idx) => BookPreviewWidget(
                                        style: style,
                                        name: continueReadBooks!
                                                .continueReadingResponses[idx]
                                                .book
                                                ?.bookName ??
                                            '',
                                        image: continueReadBooks!
                                                .continueReadingResponses[idx]
                                                .book
                                                ?.thumbnailUrl ??
                                            '',
                                        author: continueReadBooks!
                                                .continueReadingResponses[idx]
                                                .book
                                                ?.authorName ??
                                            '',
                                        onTap: () {
                                          final bookPreview = BooksResponse(
                                            bookName: continueReadBooks!
                                                .continueReadingResponses[idx]
                                                .book
                                                ?.bookName,
                                            bookId: continueReadBooks!
                                                .continueReadingResponses[idx]
                                                .book
                                                ?.bookId,
                                            authorName: continueReadBooks!
                                                .continueReadingResponses[idx]
                                                .book
                                                ?.authorName,
                                            thumbnailUrl: continueReadBooks!
                                                .continueReadingResponses[idx]
                                                .book
                                                ?.thumbnailUrl,
                                            favourite: continueReadBooks!
                                                .continueReadingResponses[idx]
                                                .book
                                                ?.favourite,
                                            continueChapter: continueReadBooks!
                                                .continueReadingResponses[idx]
                                                .chapterId,
                                          );
                                          context.push(
                                            Routes.aboutBookScreen,
                                            extra: bookPreview,
                                          );
                                        },
                                      ),
                                      separatorBuilder: (ctx, idx) => 20.wGap,
                                    ),
                                  )
                                else
                                  Text(
                                    appLocalizations.noBooksAvailable,
                                    style: style.regular14lightGrey,
                                  )
                              ],
                            ),
                          ),
                        ),
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: categoryList.length,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (ctx, idx) {
                          final book = booksByCategory[
                              categoryList[idx].categoryId?.toInt()];
                          if (idx % 2 == 0) {
                            return BookBannerWidget(
                              categoryName: categoryList[idx].categoryName ?? '',
                              bookPreview: book?.booksResponses ?? [],
                              onShowAllTap: () {
                                context
                                    .push(
                                  Routes.booksListScreen,
                                  extra: BooksListScreenArgs(
                                    categoryName:
                                        categoryList[idx].categoryName ?? '',
                                    bookPreview: book?.booksResponses ?? [],
                                  ),
                                )
                                    .then((val) {
                                  if (context.mounted) {
                                    context
                                        .read<BooksBloc>()
                                        .add(GetAllBooksCategoriesEvent());
                                    context
                                        .read<BooksBloc>()
                                        .add(GetContinueReadBooksEvent());
                                  }
                                });
                              },
                              bookBlocContext: context,
                            );
                          } else {
                            return BookBannerHoriWidget(
                              style: style,
                              theme: theme,
                              size: size,
                              categoryName: categoryList[idx].categoryName ?? '',
                              bookPreview: book?.booksResponses ?? [],
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class BookBannerHoriWidget extends StatelessWidget {
  const BookBannerHoriWidget({
    super.key,
    required this.style,
    required this.theme,
    required this.size,
    required this.categoryName,
    required this.bookPreview,
  });

  final TextStyleThemeExtension style;
  final ThemeData theme;
  final Size size;
  final String categoryName;
  final List<BooksResponse> bookPreview;

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    AssetsPath.diyaImage,
                    height: 20,
                    width: 20,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    categoryName,
                    style: style.bold16,
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  context
                      .push(
                    Routes.booksListScreen,
                    extra: BooksListScreenArgs(
                      categoryName: categoryName,
                      bookPreview: bookPreview,
                    ),
                  )
                      .then((val) {
                    if (context.mounted) {
                      context
                          .read<BooksBloc>()
                          .add(GetAllBooksCategoriesEvent());
                      context
                          .read<BooksBloc>()
                          .add(GetContinueReadBooksEvent());
                    }
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(
                    color: theme.primaryColor,
                    width: 1.2,
                  ))),
                  child: Text(
                    appLocalizations.showAll,
                    style: style.regular14?.copyWith(
                      color: theme.primaryColor,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
          10.hGap,
          if (bookPreview.isNotEmpty)
            SizedBox(
              height: size.height * 0.16,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemCount: bookPreview.length,
                itemBuilder: (ctx, idx) => BookPreviewWidget(
                  style: style,
                  name: bookPreview[idx].bookName ?? '',
                  image: bookPreview[idx].thumbnailUrl ?? '',
                  author: bookPreview[idx].authorName ?? '',
                  onTap: () {
                    context.push(
                      Routes.aboutBookScreen,
                      extra: bookPreview[idx],
                    );
                  },
                ),
                separatorBuilder: (ctx, idx) => 20.wGap,
              ),
            )
          else
            Text(
              appLocalizations.noBooksAvailable,
              style: style.regular14lightGrey,
            )
        ],
      ),
    );
  }
}

class BookPreviewWidget extends StatelessWidget {
  const BookPreviewWidget({
    super.key,
    required this.style,
    required this.image,
    required this.name,
    required this.author,
    this.onTap,
  });

  final TextStyleThemeExtension style;
  final String image;
  final String name;
  final String author;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 85.0),
        child: Container(
          width:263.w,
          // height:80.h,
          alignment:Alignment.center,
          margin: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
             color: Colors.white70,
            // gradient: LinearGradient(
            //   colors: [ Colors.white.withOpacity(0.6),  Colors.white.withOpacity(0.1)], // Your gradient colors// Ending point
            // ),
            border: Border.all(
              color: Colors.white, // or any color
              width: 1.0,         // 1px border
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 1,
                spreadRadius: 1,
              ),
            ],
          ),
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  image,
                  width: 80.w,
                  height:80.h,
                  fit: BoxFit.cover,
                ),
              ),
              10.wGap,
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: style.bold16?.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  4.hGap,
                  Text(
                    author,
                    style: style.mediumGrey11,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
