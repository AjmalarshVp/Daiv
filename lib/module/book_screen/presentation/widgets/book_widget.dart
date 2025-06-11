import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/book_screen/data/book_preview_model.dart';
import 'package:daiv/module/book_screen/presentation/bloc/books_bloc.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class BookBannerWidget extends StatefulWidget {
  const BookBannerWidget({
    super.key,
    required this.categoryName,
    required this.bookPreview,
    this.onShowAllTap,
    required this.bookBlocContext,
  });

  final String categoryName;
  final List<BooksResponse> bookPreview;
  final VoidCallback? onShowAllTap;
  final BuildContext bookBlocContext;

  @override
  BookBannerWidgetState createState() => BookBannerWidgetState();
}

class BookBannerWidgetState extends State<BookBannerWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    final appLocalizations = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                    widget.categoryName,
                    style: style.bold16,
                  ),
                ],
              ),
              GestureDetector(
                onTap: widget.onShowAllTap,
                child: Container(
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(
                    color: theme.primaryColor,
                    width: 1.2,
                  ))),
                  child: Text(
                    appLocalizations.showAll,
                    style: style.regular14
                        ?.copyWith(color: theme.primaryColor, height: 1.2),
                  ),
                ),
              )
            ],
          ),
          10.hGap,
          if (widget.bookPreview.isNotEmpty)
            SizedBox(
              height: size.height * 0.24,
              child: ListView.separated(
                itemCount: widget.bookPreview.length,
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemBuilder: (ctx, idx) => ShowBookWidget(
                  author: widget.bookPreview[idx].authorName ?? '',
                  image: widget.bookPreview[idx].thumbnailUrl ?? '',
                  name: widget.bookPreview[idx].bookName ?? '',
                  onTap: () {
                    context
                        .push(
                      Routes.aboutBookScreen,
                      extra: widget.bookPreview[idx],
                    )
                        .then((_) {
                      if (context.mounted) {
                        context
                            .read<BooksBloc>()
                            .add(GetContinueReadBooksEvent());
                      }
                    });
                    ;
                  },
                ),
                separatorBuilder: (ctx, idx) => 15.wGap,
              ),
            )
          else
            Text(
              appLocalizations.noBooksAvailable,
              style: style.regular14lightGrey,
            ),
        ],
      ),
    );
  }
}

class ShowBookWidget extends StatelessWidget {
  const ShowBookWidget({
    super.key,
    required this.image,
    required this.name,
    required this.author,
    this.onTap,
  });

  final String image;
  final String name;
  final String author;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.network(
              image,
              height: 140,
              width: 120,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            name,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            textAlign: TextAlign.left,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            author,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.normal,
              color: Theme.of(context).disabledColor,
            ),
            textAlign: TextAlign.left,
          ),
        ],
      ),
    );
  }
}
