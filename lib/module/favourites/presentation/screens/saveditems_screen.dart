import 'package:daiv/module/account_settings/presentation/screens/account_settings_screen.dart';
import 'package:daiv/module/favourites/data/pujari_model.dart';
import 'package:daiv/module/favourites/presentation/widgets/pujarilist_widget.dart';
import 'package:daiv/module/favourites/presentation/widgets/templeitem_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';

import '../../data/book_model.dart';
import '../../data/music_model.dart';
import '../../data/product_model.dart';
import '../../data/temple_model.dart';
import '../../data/video_model.dart';
import '../widgets/bookitem_widget.dart';
import '../widgets/musicitem_widget.dart';
import '../widgets/productitem_widget.dart';
import '../widgets/videoitema_widget.dart';

class SavedItemsScreen extends StatefulWidget {
  const SavedItemsScreen({Key? key}) : super(key: key);

  @override
  State<SavedItemsScreen> createState() => _SavedItemsScreenState();
}

class _SavedItemsScreenState extends State<SavedItemsScreen> {
  bool isFavoriteSelected = true;


  final List<MusicItem> musicItem = [
    MusicItem(
      title: "Shiva Parvathi Chalisa",
      artistName: "Ashwika Singh",
      imageUrl: "assets/png/shiva.png",
    ),
    MusicItem(
      title: "Shiva Parvathi Chalisa",
      artistName: "Ashwika Singh",
      imageUrl: "assets/png/shiva.png",
    ),
    MusicItem(
      title: "Shiva Parvathi Chalisa",
      artistName: "Ashwika Singh",
      imageUrl: "assets/png/shiva.png",
    ),

  ];


  final List<VideoItem> videoItems = [
    VideoItem(
      title: "05:30",
      imageUrl: "assets/png/video1.png",
      videoName: 'Understanding Rahu and Ketu',
    ),
    VideoItem(
      title: "05:30",
      imageUrl: "assets/png/video1.png",
      videoName: 'Understanding Rahu and Ketu',
    ),
    VideoItem(
      title: "05:30",
      imageUrl: "assets/png/video1.png",
      videoName: 'Understanding Rahu and Ketu',
    ),
    VideoItem(
      title: "05:30",
      imageUrl: "assets/png/video1.png",
      videoName: 'Understanding Rahu and Ketu',
    ),
  ];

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


  List<BookItem> sampleBooks = [
    BookItem(
      imageUrl: "assets/png/sacred.png",
      bookName: "Bhagavad Gita",
      artistName: "Vyasa",
    ),
    BookItem(
      imageUrl: "assets/png/sacred.png",
      bookName: "Ramayana",
      artistName: "Valmiki",
    ),
    BookItem(
      imageUrl: "assets/png/sacred.png",
      bookName: "Vedas",
      artistName:  "Vyasa",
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

  final List<PujariModel>pujari = [
    PujariModel(
        imageUrl: "assets/png/pujari_1.png",
        pujariName: "Ramkishan ji",
        price: 1999,
        experience: 8,
        location: 'Bangalore'
    ),
    PujariModel(
        imageUrl: "assets/png/pujari_2.png",
        pujariName: "Kishan ji",
        price: 1999,
        experience: 8,
        location: 'Bangalore'
    ),
    PujariModel(
        imageUrl: "assets/png/pujari_1.png",
        pujariName: "Ramkishan ji",
        price: 1999,
        experience: 8,
        location: 'Bangalore'
    ),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Saved'),
      body:  Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildButton(
                    label: "Favorites",
                    isSelected: isFavoriteSelected,
                    onTap: () {
                      setState(() {
                        isFavoriteSelected = true;
                      });
                    },
                  ),
                  const SizedBox(width: 16),
                  _buildButton(
                    label: "Wishlist",
                    isSelected: !isFavoriteSelected,
                    onTap: () {
                      setState(() {
                        isFavoriteSelected = false;
                      });
                    },
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: isFavoriteSelected
                    ? [
                  MusicItemWidget(musicItems: musicItem),
                  32.hGap,
                  VideosItemWidget(videoItems: videoItems),
                  32.hGap,
                  TempleItemWidget(templeItem: temples),
                  32.hGap,
                  BookItemWidget(bookItem: sampleBooks),
                ]
                    : [
                  ProductItemWidget(  productItems: products,),
                  32.hGap,
                  PujarilistWidget(pujariList: pujari,  ),
                ],
              ),
            ),
          ],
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
        width: 191,
        height: 32,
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
              color: isSelected ? Color(0xFFAE6F29) : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
