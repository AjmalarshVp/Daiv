import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/community_screen/data/community_posts_model.dart'
    as comm;
import 'package:daiv/module/global_search/data/searc_video_model.dart';
import 'package:daiv/module/global_search/data/search_book_model.dart';
import 'package:daiv/module/global_search/data/search_community_model.dart';
import 'package:daiv/module/global_search/data/search_music_model.dart';
import 'package:daiv/module/global_search/domain/search_repository.dart';
import 'package:daiv/module/global_search/presentation/bloc/search_bloc.dart';
import 'package:daiv/module/global_search/presentation/widgets/community_card.dart';
import 'package:daiv/module/global_search/presentation/widgets/filter_by_category.dart';
import 'package:daiv/module/global_search/presentation/widgets/music_card.dart';
import 'package:daiv/module/global_search/presentation/widgets/seva_card.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/books_card.dart';
import '../widgets/coming_soon.dart';

class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final TextEditingController _editingController = TextEditingController();
  final SearchBloc _bloc = SearchBloc(SearchRepository());

  final List<Map<String, String>> categories = [
    {'icon': SvgIcons.songIcon, 'name': 'Music'},
    {'icon': SvgIcons.videoIcon, 'name': 'Videos'},
    {'icon': SvgIcons.bookIcon, 'name': 'Books'},
    {'icon': SvgIcons.pujariIcon, 'name': 'Pujari'},
    {'icon': SvgIcons.samagriIcon, 'name': 'Samagri'},
    {'icon': SvgIcons.poojaIcon, 'name': 'Puja Kit'},
    {'icon': SvgIcons.communityIcon, 'name': 'Community'},
    {'icon': SvgIcons.sevaaIcon, 'name': 'Seva'},
    {'icon': SvgIcons.prasadamIcon, 'name': 'Prasadam'},
    {'icon': SvgIcons.donationIcon, 'name': 'Donation'},
  ];

  List<SearchVideoModel> videoResponseList = [];
  List<BookSearch> bookResponseList = [];
  List<SearchMusicModel> music = [];
  List<CommunityPost> communityPosts = [];
  bool isLoading = false;
  bool isMusicEmpty = false;
  bool isVideosEmpty = false;
  bool isBooksEmpty = false;
  bool isCommunityPostsEmpty = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppBar(
        title: '',
        action: [
          Container(
            height: 48.h,
            width: 300.w,
            alignment: Alignment.topCenter,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 0,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              onSubmitted: (val) {
                _bloc.add(SearchDataEvent(searchText: val));
              },
              controller: _editingController,
              style: theme
                  .extension<TextStyleThemeExtension>()!
                  .regular12!
                  .copyWith(
                    color: const Color(0xff67687C),
                    fontSize: 13,
                  ),
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                border: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                hintText: 'Search',
                // contentPadding: const EdgeInsets.only(top: 15),
                hintStyle: theme
                    .extension<TextStyleThemeExtension>()!
                    .regular12!
                    .copyWith(
                      color: const Color(0xff67687C),
                      fontSize: 13,
                    ),
                isDense: true,
                contentPadding: EdgeInsets.only(top: 10),
                prefixIcon: CustomSvgIcons(
                  icon: SvgIcons.searchIcon,
                  height: 20.h,
                ),
              ),
            ),
          ),
          15.wGap,
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              AssetsPath.bg,
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: BlocProvider(
            create: (context) => _bloc,
            child: BlocConsumer<SearchBloc, SearchState>(
              listener: (context, state) {
                // Add your listener logic if required
                print('curr state $state');
                if (state is SearchingState) {
                  isLoading = true;
                }
                if (state is BookListState) {
                  bookResponseList = state.book;
                  isBooksEmpty = bookResponseList.isEmpty;
                  isLoading = false;
                }
                if (state is VideoListState) {
                  videoResponseList = state.video;
                  isVideosEmpty = videoResponseList.isEmpty;
                  isLoading = false;
                }
                if (state is MusicListState) {
                  music = state.music;
                  isMusicEmpty = music.isEmpty;
                  isLoading = false;
                }
                if (state is CommunityPostsListState) {
                  communityPosts = state.communityPosts;
                  isCommunityPostsEmpty = communityPosts.isEmpty;
                  isLoading = false;
                }
              },
              builder: (context, state) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isLoading)
                          const Center(child: CircularProgressIndicator())
                        else
                          Column(
                            children: [
                              32.hGap,
                              if (state is SetFilterState)
                                Row(
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        foregroundColor: Colors.black,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          side: BorderSide(
                                              color: Colors.grey.shade300),
                                        ),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 17.w),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          CustomSvgIcons(
                                            icon:
                                                categories[int.parse(state.id)]
                                                    ['icon']!,
                                          ),
                                          8.wGap,
                                          Text(
                                            categories[int.parse(state.id)]
                                                ['name']!,
                                            style: style.medium14!,
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                    10.wGap,
                                    CustomSvgIcons(
                                      onTap: () =>
                                          _bloc.add(RemoveFilterEvent()),
                                      icon: SvgIcons.cutIcon,
                                    ),
                                  ],
                                )
                              else
                                FilterByCategory(
                                  categories: categories,
                                  onPressed: (int index) {
                                    _bloc.add(
                                        SetFilterEvent(id: index.toString()));
                                  },
                                ),
                              24.hGap,
                              if (isMusicEmpty &&
                                  isBooksEmpty &&
                                  isVideosEmpty &&
                                  isCommunityPostsEmpty)
                                const Center(
                                  child: Text('No Results found'),
                                )
                              else
                                BlocBuilder<SearchBloc, SearchState>(
                                  builder: (context, state) {
                                    if (state is! SetFilterState) {
                                      return Column(
                                        children: [
                                          if (videoResponseList.isNotEmpty)
                                            SevaCard(
                                                response: videoResponseList),
                                          24.hGap,
                                          if (music.isNotEmpty)
                                            MusicCard(musicModel: music),
                                          24.hGap,
                                          if (bookResponseList.isNotEmpty)
                                            BooksCard(
                                              booksResponse: bookResponseList,
                                            ),
                                          24.hGap,
                                          if (communityPosts.isNotEmpty)
                                            CommunitySearchCard(
                                              posts: communityPosts,
                                            ),
                                        ],
                                      );
                                    }
                                    final categoryName =
                                        categories[int.parse(state.id)]
                                            ['name']!;
                                    switch (categoryName) {
                                      case 'Pujari':
                                        return const ComingSoonWidget(
                                          image: AssetsPath.purohit,
                                        );
                                      case 'Samagri':
                                        return const ComingSoonWidget(
                                          image: AssetsPath.lordganesha,
                                        );
                                      case 'Puja Kit':
                                        return const ComingSoonWidget(
                                          image: AssetsPath.lordganesha,
                                        );
                                      case 'Music':
                                        return MusicCard(
                                          musicModel: music,
                                        );
                                      case 'Books':
                                        return BooksCard(
                                          booksResponse: bookResponseList,
                                        );
                                      case 'Community':
                                        return CommunitySearchCard(
                                          posts: communityPosts,
                                        );
                                      case 'Videos':
                                        return SevaCard(
                                          response: videoResponseList,
                                        );
                                      default:
                                        return const SizedBox();
                                    }
                                  },
                                ),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
