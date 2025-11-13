import 'package:daiv/module/favourites/data/product_model.dart';
import 'package:daiv/module/favourites/data/pujari_model.dart';
import 'package:daiv/module/favourites/domain/fav_repo_impl.dart';
import 'package:daiv/module/favourites/presentation/bloc/fav_bloc.dart';
import 'package:daiv/module/favourites/presentation/widgets/bookitem_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/musicitem_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/pujarilist_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/templeitem_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/videoitema_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SavedItemsScreen extends StatefulWidget {
  const SavedItemsScreen({super.key});

  @override
  State<SavedItemsScreen> createState() => _SavedItemsScreenState();
}

class _SavedItemsScreenState extends State<SavedItemsScreen>
    with SingleTickerProviderStateMixin {
  final ValueNotifier<bool> isFavoriteSelected = ValueNotifier<bool>(true);
  late TabController _tabController;
  late FavBloc _bloc;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    _bloc = FavBloc(FavRepoImpl())..add(GetFavVideos());
    _bloc.add(GetFavMusics());
    _bloc.add(GetFavBooks());
    // _bloc.add(GetFavTemples());

    super.initState();
  }

  final List<ProductItem> products = [
    ProductItem(
      imageUrl: "assets/png/agarbatti.png",
      productName: "Agarbatthi Packet ",
      rating: 4.5,
      numberOfRatings: 120,
      price: 999,
      scratchedPrice: 1299,
      discount: "50%",
    ),
    ProductItem(
      imageUrl: "assets/png/betel_leaf.png",
      productName: "Betel Leaf",
      rating: 4.0,
      numberOfRatings: 85,
      price: 899,
      scratchedPrice: 1199,
      discount: "25%",
    ),
    ProductItem(
      imageUrl: "assets/png/agarbatti.png",
      productName: "Agarbatthi Packet ",
      rating: 4.5,
      numberOfRatings: 120,
      price: 999,
      scratchedPrice: 1299,
      discount: "50%",
    ),
  ];

  final List<PujariModel> pujari = [
    PujariModel(
        imageUrl: "assets/png/pujari_1.png",
        pujariName: "Ramkishan ji",
        price: 1999,
        experience: 8,
        location: 'Bangalore'),
    PujariModel(
        imageUrl: "assets/png/pujari_2.png",
        pujariName: "Kishan ji",
        price: 1999,
        experience: 8,
        location: 'Bangalore'),
    PujariModel(
        imageUrl: "assets/png/pujari_1.png",
        pujariName: "Ramkishan ji",
        price: 1999,
        experience: 8,
        location: 'Bangalore'),
  ];

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    return CustomScaffold(
      appBar: CustomAppBar(title: appLocalization.saved),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: SingleChildScrollView(
            child: BlocProvider(
              create: (context) => _bloc,
              child: Column(
                children: [
                  // ValueListenableBuilder(
                  //   valueListenable: isFavoriteSelected,
                  //   builder: (context, val, _) {
                  //     return Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         _buildButton(
                  //           label: "Favorites",
                  //           isSelected: val,
                  //           onTap: () {
                  //             isFavoriteSelected.value = true;
                  //             _bloc.add(GetFavVideos());
                  //             _bloc.add(GetFavMusics());
                  //             _bloc.add(GetFavBooks());
                  //             _bloc.add(GetFavTemples());
                  //           },
                  //         ),
                  //         const SizedBox(width: 16),
                  //         _buildButton(
                  //           label: "Wishlist",
                  //           isSelected: !val,
                  //           onTap: () {
                  //             isFavoriteSelected.value = false;
                  //           },
                  //         ),
                  //       ],
                  //     );
                  //   },
                  // ),
                  ValueListenableBuilder(
                    valueListenable: isFavoriteSelected,
                    builder: (context, val, _) {
                      if (val) {
                        return Column(
                          children: [
                            24.hGap,
                            BlocBuilder<FavBloc, FavState>(
                              buildWhen: (pre, cur) {
                                return (cur is FavMusicsState);
                              },
                              builder: (context, state) {
                                if (state is FavMusicsState) {
                                  if (state.data.isEmpty) {
                                    return 0.hGap;
                                  }
                                  return MusicItemWidget(
                                    musicItems: state.data,
                                    onBack: () {
                                      _bloc.add(GetFavMusics());
                                    },
                                    onUnLike: (int id) {
                                      _bloc.add(LikeUnLikeMusics(id: id));
                                      _bloc.add(GetFavMusics());
                                    },
                                  );
                                } else {
                                  return 0.hGap;
                                }
                              },
                            ),
                            24.hGap,
                            BlocBuilder<FavBloc, FavState>(
                              buildWhen: (pre, cur) {
                                return (cur is FavVideosState);
                              },
                              builder: (context, state) {
                                if (state is FavVideosState) {
                                  print("Statr: "+state.data.toString());
                                  if (state.data.isEmpty) {
                                    return 0.hGap;
                                  }
                                  return VideosItemWidget(
                                    videoItems: state.data,
                                    onBack: () {
                                      _bloc.add(GetFavVideos());
                                    },
                                  );
                                } else {
                                  return 0.hGap;
                                }
                              },
                            ),
                            // 24.hGap,
                            // BlocBuilder<FavBloc, FavState>(
                            //   buildWhen: (pre, cur) {
                            //     return (cur is FavTempleState);
                            //   },
                            //   builder: (context, state) {
                            //     if (state is FavTempleState) {
                            //       if (state.data.isEmpty) {
                            //         return 0.hGap;
                            //       }
                            //       return TempleItemWidget(
                            //         templeItem: state.data, onLike: (int id) {
                            //         _bloc.add(LikeUnLikeTemple(id: id));
                            //         _bloc.add(GetFavTemples());
                            //       },
                            //       );
                            //     } else {
                            //       return 0.hGap;
                            //     }
                            //   },
                            // ),
                            24.hGap,
                            BlocConsumer<FavBloc, FavState>(
                              listener: (context, state) {
                                if (state is BookLikeState) {
                                  _bloc.add(GetFavBooks());
                                }
                              },
                              listenWhen: (pre, cur) {
                                return (cur is FavBooksState);
                              },
                              buildWhen: (pre, cur) {
                                return (cur is FavBooksState);
                              },
                              builder: (context, state) {
                                if (state is FavBooksState) {
                                  if (state.data.isEmpty) {
                                    return 0.hGap;
                                  }
                                  return BookItemWidget(
                                    bookItem: state.data,
                                    onLike: (int id) {
                                      _bloc.add(LikeUnLikeBook(id: id));
                                    },
                                    onBack: () {
                                      _bloc.add(GetFavBooks());
                                    },
                                  );
                                } else {
                                  return 0.hGap;
                                }
                              },
                            ),
                          ],
                        );
                      } else {
                        return Column(
                          children: [
                            ProductItemWidget(
                              productItems: products,
                            ),
                            32.hGap,
                            PujarilistWidget(
                              pujariList: pujari,
                            ),
                          ],
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160.w,
        height: 32.h,
        padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.14),
                    offset: const Offset(0, 4),
                    blurRadius: 12,
                  ),
                ]
              : [],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
                color: isSelected ? const Color(0xFFAE6F29) : Colors.grey,
                fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
