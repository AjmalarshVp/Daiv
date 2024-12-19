import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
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
import 'package:daiv/module/book_screen/data/book_category_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class Books extends StatefulWidget {
  const Books({super.key});

  @override
  State<Books> createState() => _BooksState();
}

class _BooksState extends State<Books> {
  final List<String> categories = [
    'Mythological stories of India',
    'Sacred Books',
    'Rituals and Puja'
  ];

  BookCategoryModel? bookCategories;
  BookPreviewModel? bookPreviews;
  bool isLoading = false;
  Map<int, BookPreviewModel> booksByCategory = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return BlocProvider(
      create: (context) =>
          BooksBloc(BookRepositoryImpl())..add(GetAllBooksCategoriesEvent()),
      child: CustomScaffold(
        appBar: CustomAppBar(
          title: 'Books',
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
          },
          builder: (context, state) {
            if (isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (bookCategories != null) {
              final categoryList = bookCategories?.content ?? <Content>[];
              return SafeArea(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: categoryList.length,
                  itemBuilder: (ctx, idx) {
                    final book =
                        booksByCategory[categoryList[idx].categoryId?.toInt()];
                    if (idx % 2 == 0) {
                      return BookBannerWidget(
                        categoryName: categoryList[idx].categoryName ?? '',
                        bookPreview: book?.booksResponses ?? [],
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
                    AssetsPath.Group3,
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
                  context.push(
                    Routes.booksListScreen,
                    extra: BooksListScreenArgs(
                      categoryName: categoryName,
                      bookPreview: bookPreview,
                    ),
                  );
                },
                child: Text(
                  'Show All',
                  style: style.regular14?.copyWith(
                    color: theme.primaryColor,
                    decoration: TextDecoration.underline,
                    decorationColor: theme.primaryColor,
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
                ),
                separatorBuilder: (ctx, idx) => 20.wGap,
              ),
            )
          else
            Text(
              'No books available',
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
  });

  final TextStyleThemeExtension style;
  final String image;
  final String name;
  final String author;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 2,
            spreadRadius: 2,
          ),
        ],
      ),
      width: 250.w,
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.network(
              image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          10.wGap,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
    );
  }
}
