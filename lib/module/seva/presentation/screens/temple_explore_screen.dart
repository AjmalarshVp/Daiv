import 'package:daiv/module/seva/arguments/seva_arguments.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/available_temple_item_model.dart';
import 'package:daiv/module/seva/data/donation_temple_screen_args.dart';
import 'package:daiv/module/seva/data/prasadham_temple_screen_args.dart';
import 'package:daiv/module/seva/data/seva_temple_screen_args.dart';
import 'package:daiv/module/seva/data/temple_explore_args.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../data/temple_explore_model.dart';

class TempleExploreScreen extends StatefulWidget {
  const TempleExploreScreen({super.key, required this.args});

  final TempleExploreArgs args;

  @override
  State<TempleExploreScreen> createState() => _TempleExploreScreenState();
}

class _TempleExploreScreenState extends State<TempleExploreScreen> {
  late final SevaBloc _bloc;
  AvailableTypeTempleModel? templeData;

  @override
  void initState() {
    super.initState();
    _bloc = SevaBloc(SevaRepositoryImpl())
      ..add(
        GetTempleByItem(
          item: widget.args.item,
          itemId: widget.args.itemId,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final List<Temple> temples = [
      Temple(
          name: 'Shri Ram Mandir',
          image: 'assets/png/shri_ram_mandir.png',
          deity: 'Lord Ram',
          rating: 4.8,
          location: 'Varanasi',
          icon: 'heart.svg'),
      Temple(
          name: 'Brahadeshwara Temple',
          image: 'assets/png/brahadeshwara_temple.png',
          deity: 'Lord Shiva',
          rating: 4.7,
          location: 'Thanjavur, Tamil Nadu',
          icon: 'heart.svg'),
      Temple(
          name: 'Meenakshi Amman Temple',
          image: 'assets/png/meenakshi_amman_temple.png',
          deity: 'Goddess Meenakshi',
          rating: 4.9,
          location: 'Madurai, Tamil Nadu',
          icon: 'heart.svg'),
    ];
    return BlocProvider(
      create: (context) => _bloc,
      child: CustomScaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: 'Filtered Temples',
          action: [
            IconButton(
              icon: CustomSvgIcons(icon: SvgIcons.searchIcon),
              onPressed: () {},
            ),
            IconButton(
              icon: CustomSvgIcons(icon: SvgIcons.notificationIcon),
              onPressed: () {},
            ),
            IconButton(
              icon: CustomSvgIcons(icon: SvgIcons.cart_icon),
              onPressed: () {},
            ),
            const SizedBox(width: 0.1),
          ],
        ),
        body: BlocConsumer<SevaBloc, SevaState>(
          listener: (context, state) {
            if (state is TempleDataByItemFetchedState) {
              templeData = state.templeData;
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AssetsPath.bg),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  children: [
                    if (templeData != null)
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 15),
                          itemCount: templeData?.content.length,
                          itemBuilder: (context, index) {
                            final temple = templeData?.content[index];
                            return GestureDetector(
                              onTap: () {
                                if (temple != null &&
                                    widget.args.item.toLowerCase().contains(
                                          'seva',
                                        )) {
                                  context.push(
                                    Routes.sevaTemple,
                                    extra: SevaTempleScreenArgs(
                                      itemId: widget.args.itemId,
                                      itemType: widget.args.item,
                                      temple: temple,
                                    ),
                                  );
                                } else if (temple != null &&
                                    widget.args.item
                                        .toLowerCase()
                                        .contains('prasadham')) {
                                  print('prasadham');
                                  context.push(
                                    Routes.prasadhamTempleScreen,
                                    extra: PrasadhamTempleScreenArgs(
                                      temple: temple,
                                      itemType: widget.args.item,
                                      itemId: widget.args.itemId,
                                    ),
                                  );
                                } else if (temple != null &&
                                    widget.args.item
                                        .toLowerCase()
                                        .contains('donation')) {
                                  context.push(
                                    Routes.donationTempleScreen,
                                    extra: DonationTempleScreenArgs(
                                      temple: temple,
                                      itemType: widget.args.item,
                                      itemId: widget.args.itemId,
                                    ),
                                  );
                                }
                              },
                              child: Container(
                                margin:
                                    const EdgeInsets.symmetric(vertical: 10),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      blurRadius: 5,
                                      spreadRadius: 2,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            child: Image.network(
                                              temple?.templeThumbnailUrl ?? '',
                                              width: double.infinity,
                                              height: 190,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Positioned(
                                            right: 10,
                                            top: 10,
                                            child: IconButton(
                                              icon: CustomSvgIcons(
                                                  icon: SvgIcons.heartIcon),
                                              onPressed: () {},
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            temple?.templeName ?? '',
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF363B4B),
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Row(
                                            children: [
                                              Text(
                                                " ${temple?.mainDeityName}",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Row(
                                                children: [
                                                  CustomSvgIcons(
                                                      icon: SvgIcons.starIcon),
                                                  const SizedBox(width: 5),
                                                  Text(
                                                    "${temple?.rating} Ratings",
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: Colors.grey[500],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 5),
                                          Row(
                                            children: [
                                              CustomSvgIcons(
                                                  icon: SvgIcons.location_icon),
                                              const SizedBox(width: 5),
                                              Expanded(
                                                child: Text(
                                                  temple?.address ?? '',
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      )
                    else
                      const Center(child: CircularProgressIndicator()),
                  ],
                ),
              ),
            );
          },
        ),
        // bottomNavigationBar: const FilterAndSortingWidget(),
      ),
    );
  }
}
