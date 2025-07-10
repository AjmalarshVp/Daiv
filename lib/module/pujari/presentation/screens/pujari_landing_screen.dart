import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari/domain/pujari_repo_impl.dart';
import 'package:daiv/module/pujari/presentation/arguments/puja_details_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/puja_list_args.dart';
import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
import 'package:daiv/module/pujari/presentation/widgets/pujari_card_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PujariLandingScreen extends StatefulWidget {
  const PujariLandingScreen({super.key});

  @override
  PujariLandingScreenState createState() => PujariLandingScreenState();
}

class PujariLandingScreenState extends State<PujariLandingScreen> {
  late PujariBloc _bloc;

  @override
  void initState() {
    _bloc = PujariBloc(PujariRepoImpl())..add(GetAllPujariCategory());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Pujari',
        action: [
          CustomSvgIcons(
            icon: SvgIcons.searchIcon,
            onTap: () => context.push(Routes.globalSearchScreen),
          ),
          10.wGap,
          CustomSvgIcons(
            icon: SvgIcons.heart,
            onTap: () => context.push(Routes.savedItemsScreen),
          ),
          10.wGap,
          CustomSvgIcons(
            icon: SvgIcons.cart_icon,
          ),
          15.wGap,
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: BlocProvider(
            create: (context) => _bloc,
            child: Column(
              children: [
                10.hGap,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 0.w),
                  child: CommonSeeMoreListTile(
                    txt: "Explore puja types and book purohi",
                    // appLocalization.exploreTemple,
                    seeMoreText: "",
                    isSeeMore: false,
                    onTap: () {
                      // context.push(
                      //   Routes.allExploreTempleScreen,
                      //   extra: exploreTemples,
                      // );
                    },
                  ),
                ),
                10.hGap,
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   children: [
                //     Image.asset(
                //       AssetsPath.Group3,
                //       fit: BoxFit.cover,
                //     ),
                //     const SizedBox(width: 5),
                //     const Text(
                //       'Explore puja types and book purohit',
                //       style: TextStyle(
                //           fontSize: 16, fontWeight: FontWeight.w700),
                //     ),
                //   ],
                // ),
                BlocBuilder<PujariBloc, PujariState>(
                  builder: (context, state) {
                    if (state is PujariCategoryState) {
                      return Expanded(
                        child: ListView.builder(
                          itemCount: state.data.length,
                          itemBuilder: (context, index) {
                            if (state.data[index].subCategories.isNotEmpty) {
                              return Padding(
                                padding: EdgeInsets.only(left: 5.w),
                                child: Column(
                                  children: [
                                    5.hGap,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          state.data[index].categoryName,
                                          style: style.bold14!,
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            context.push(
                                              Routes.pujariListLandingScreen,
                                              extra: PujaListArgs(
                                                categoryName: state
                                                    .data[index].categoryName,
                                                id: state
                                                    .data[index].categoryId,
                                              ),
                                            );
                                          },
                                          child: const Text(
                                            'See more',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              decoration:
                                                  TextDecoration.underline,
                                              decorationColor:
                                                  Color(0xffA06329),
                                              color: Color(0xffa06329),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    5.hGap,
                                    SizedBox(
                                      height: 230.h,
                                      width: double.infinity,
                                      child: ListView.separated(
                                        itemCount: state
                                            .data[index].subCategories.length,
                                        scrollDirection: Axis.horizontal,
                                        shrinkWrap: true,
                                        itemBuilder: (context, indexJ) {
                                          var subData =
                                              state.data[index].subCategories;
                                          return PujariCardWidget(
                                            assets: subData[indexJ].imageUrl,
                                            title:
                                                subData[indexJ].subCategoryName,
                                            onTap: () {
                                              context.push(
                                                Routes.pujaDetailScreen,
                                                extra: PoojaDetailArgs(
                                                  pujaType: subData[indexJ]
                                                      .subCategoryName,
                                                  imagePath:
                                                      subData[indexJ].imageUrl,
                                                  id: subData[indexJ]
                                                      .subCategoryId,
                                                ),
                                              );
                                            },
                                            onButtonTap: () {},
                                          );
                                        },
                                        separatorBuilder:
                                            (BuildContext context, int index) {
                                          return 10.wGap;
                                        },
                                      ),
                                    ),
                                    20.hGap,
                                  ],
                                ),
                              );
                            } else {
                              return const SizedBox.shrink();
                            }
                          },
                        ),
                      );
                    } else {
                      return Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height / 3.h,
                          ),
                          Center(child: const CircularProgressIndicator()),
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
}
