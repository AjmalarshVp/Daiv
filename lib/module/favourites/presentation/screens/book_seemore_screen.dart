import 'package:daiv/common_import.dart';
import 'package:daiv/module/book_screen/presentation/screen/arguments/chapter_list_screen_args.dart';
import 'package:daiv/module/favourites/data/book_model.dart';
import 'package:daiv/module/favourites/domain/fav_repo_impl.dart';
import 'package:daiv/module/favourites/presentation/bloc/fav_bloc.dart';
import 'package:daiv/module/global_search/presentation/bloc/search_bloc.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BookSeeMoreScreen extends StatefulWidget {
  const BookSeeMoreScreen({
    super.key,
  });

  @override
  State<BookSeeMoreScreen> createState() => _BookSeeMoreScreenState();
}

class _BookSeeMoreScreenState extends State<BookSeeMoreScreen> {
  late FavBloc _bloc;

  @override
  void initState() {
    _bloc = FavBloc(FavRepoImpl())..add(GetFavBooks());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Books'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: BlocProvider(
          create: (context) => _bloc,
          child: BlocConsumer<FavBloc, FavState>(
            listener: (context, state) {
              if (state is BookLikeState) {
                _bloc.add(GetFavBooks());
              }
            },
            builder: (context, state) {
              if (state is FavBooksState) {
                return Column(
                  children: [
                    Expanded(
                      child: GridView.builder(
                        shrinkWrap: true,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 20.0,
                          mainAxisSpacing: 2.0,
                          childAspectRatio: 0.6,
                        ),
                        itemCount: state.data.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              context.push(
                                Routes.chapterListScreen,
                                extra: ChapterScreenArgs(
                                  bookId: state.data[index].bookId.toString(),
                                  bookName: state.data[index].bookName,
                                ),
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: SizedBox(
                                    width: 160.w,
                                    height: 200.h,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: NetworkImage(
                                              state.data[index].thumbnailUrl),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                8.hGap,
                                Row(
                                  children: [
                                    SizedBox(
                                      height: 17,
                                      width: 112,
                                      child: Text(
                                        state.data[index].bookName,
                                        textAlign: TextAlign.left,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 2,
                                        style: const TextStyle(
                                          fontFamily: 'font/Family/Headings',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    20.wGap,
                                    CustomSvgIcons(
                                      icon: SvgIcons.favoriteheart,
                                      onTap: () {
                                        _bloc.add(LikeUnLikeBook(
                                            id: state.data[index].bookId));
                                      },
                                    ),
                                  ],
                                ),
                                4.hGap,
                                Text(
                                  state.data[index].authorName,
                                  style: const TextStyle(
                                    fontFamily: 'Manrope',
                                    fontSize: 11,
                                    color: Color(0xff67687C),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                8.hGap,
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }
}
