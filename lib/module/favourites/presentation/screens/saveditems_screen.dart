import 'package:daiv/module/favourites/data/book_model.dart';
import 'package:daiv/module/favourites/data/product_model.dart';
import 'package:daiv/module/favourites/data/pujari_model.dart';
import 'package:daiv/module/favourites/data/temple_model.dart';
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

class SavedItemsScreen extends StatefulWidget {
  const SavedItemsScreen({super.key});

  @override
  State<SavedItemsScreen> createState() => _SavedItemsScreenState();
}

class _SavedItemsScreenState extends State<SavedItemsScreen> {
  final ValueNotifier<bool> isFavoriteSelected = ValueNotifier<bool>(true);
  late FavBloc _bloc;

  @override
  void initState() {
    _bloc = FavBloc(FavRepoImpl())..add(GetFavVideos());
    _bloc.add(GetFavMusics());
    _bloc.add(GetFavBooks());

    super.initState();
  }

  final List<TempleItem> temples = [
    TempleItem(
      location: 'Varanasi',
      imageUrl: 'assets/png/shri_ram_mandir.png',
      templeName: 'Shri Ram Mandir',
      deityName: 'Lord Ram',
      rating: 4.8,
    ),
    TempleItem(
      location: 'Thanjavur',
      imageUrl: 'assets/png/brahadeshwara_temple.png',
      templeName: 'Brahadeshwara Temple',
      deityName: 'Lord Shiva',
      rating: 4.7,
    ),
    TempleItem(
      location: 'Madurai',
      imageUrl: 'assets/png/meenakshi_amman_temple.png',
      templeName: 'Meenakshi Amman Temple',
      deityName: 'Goddess Meenakshi',
      rating: 4.7,
    ),
  ];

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
    return CustomScaffold(
      appBar: CustomAppBar(title: 'Saved'),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ValueListenableBuilder(
                  valueListenable: isFavoriteSelected,
                  builder: (context, val, _) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildButton(
                          label: "Favorites",
                          isSelected: val,
                          onTap: () {
                            isFavoriteSelected.value = true;
                          },
                        ),
                        const SizedBox(width: 16),
                        _buildButton(
                          label: "Wishlist",
                          isSelected: !val,
                          onTap: () {
                            isFavoriteSelected.value = false;
                          },
                        ),
                      ],
                    );
                  },
                ),
                ValueListenableBuilder(
                  valueListenable: isFavoriteSelected,
                  builder: (context, val, _) {
                    if (val) {
                      return BlocProvider(
                        create: (context) => _bloc,
                        child: Column(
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
                                  if (state.data.isEmpty) {
                                    return 0.hGap;
                                  }
                                  return VideosItemWidget(
                                    videoItems: state.data,
                                  );
                                } else {
                                  return 0.hGap;
                                }
                              },
                            ),
                            32.hGap,
                            TempleItemWidget(templeItem: temples),
                            32.hGap,
                            BlocBuilder<FavBloc, FavState>(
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
                                      _bloc.add(GetFavBooks());
                                    },
                                  );
                                } else {
                                  return 0.hGap;
                                }
                              },
                            ),
                          ],
                        ),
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
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
