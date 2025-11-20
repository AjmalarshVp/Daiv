import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/models/temple_data_by_diety_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:daiv/module/seva/data/models/explore_temple_model.dart' as model;
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ExploreTempleDietyStateScreen extends StatefulWidget {
  const ExploreTempleDietyStateScreen({
    super.key,
    required this.deityName,
  });

  final String deityName;

  @override
  State<ExploreTempleDietyStateScreen> createState() =>
      _ExploreTempleDietyStateScreenState();
}

class _ExploreTempleDietyStateScreenState
    extends State<ExploreTempleDietyStateScreen> {
  late final SevaBloc _bloc;
  TempleDataByDeityModel? templeData;

  @override
  void initState() {
    super.initState();
    _bloc = SevaBloc(SevaRepositoryImpl())
      ..add(
        GetTempleByDietyNameEvent(widget.deityName),
      );
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => _bloc,
      child: CustomScaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: appLocalization.filteredTemples,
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
            if (state is AllTempleByDeitiesNameFetchedState) {
              templeData = state.templeData;
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: Container(
                // decoration: const BoxDecoration(
                //   image: DecorationImage(
                //     image: AssetImage(AssetsPath.bg),
                //     fit: BoxFit.cover,
                //   ),
                // ),
                child: Column(
                  children: [
                    if (templeData == null) ...[
                      const Center(child: CircularProgressIndicator()),
                    ] else if (templeData!.content == null ||
                        templeData!.content!.isEmpty) ...[
                      const Center(
                        child: Text(
                          "No data available",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ] else ...[
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 15),
                          itemCount: templeData!.content!.length,
                          itemBuilder: (context, index) {
                            final temple = templeData!.content![index];

                            return GestureDetector(
                              onTap: () {
                                context.push(
                                  Routes.singleExploreTempleScreen,
                                  extra: model.SevaContent.fromJson(
                                      temple.toJson()),
                                );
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
                                              temple.templeThumbnailUrl ?? '',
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
                                            temple.templeName ?? '',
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
                                                temple.mainDeityName ?? '',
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
                                                    "${temple.rating} Ratings",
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
                                                  temple.address ?? '',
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
                      ),
                    ]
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
