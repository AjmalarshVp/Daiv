import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari/domain/pujari_repo_impl.dart';
import 'package:daiv/module/pujari/presentation/arguments/pujari_screen_args.dart';
import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
import 'package:daiv/module/pujari/presentation/widgets/select_pujari_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/common_widgets/custom_svg_icons.dart'
    show CustomSvgIcons, SvgIcons;
import '../../../../utils/shimmer/select_pujari_screen_shimmer.dart';
import '../../data/model/filtered_pujari_model.dart';
import '../widgets/pujari_filter_widget.dart';

class SelectPujariScreen extends StatefulWidget {
  const SelectPujariScreen({super.key, required this.args});

  final PujariScreenArgs args;

  @override
  SelectPujariScreenState createState() => SelectPujariScreenState();
}

class SelectPujariScreenState extends State<SelectPujariScreen> {
  late PujariBloc _bloc;
  final List<String> sortingValue = [
    "Recommended",
    "Popularity",
    "Customer Rating",
    "Price (Low to High)",
    "Price (High to Low)"
  ];
  late int selectedIndex;
  bool isFav = false;
  bool isLoading = true;
  List<PujariContent> data = [];
  List<int> favList = [];

  @override
  void initState() {
    selectedIndex = -1;
    _bloc = PujariBloc(PujariRepoImpl())
      ..add(
        GetFilteredPujari(
            caste: widget.args.caste,
            mode: widget.args.mode,
            state: widget.args.state,
            date: widget.args.date,
            subCategoryId: widget.args.subCategory),
      );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: 'Select Pujari',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: 10.h,
              horizontal: 8.w,
            ),
            child: BlocProvider(
              create: (context) => _bloc,
              child: SizedBox(
                height: 780.h,
                child: BlocListener<PujariBloc, PujariState>(
                  listener: (context, state) {
                    if (state is FilteredPujariState) {
                      data = state.data;
                      isLoading = false;
                      favList = state.data
                          .where((item) => item.favourite == true)
                          .map((item) => item.id!)
                          .toList();
                    }
                  },
                  child: BlocBuilder<PujariBloc, PujariState>(
                    builder: (context, state) {
                      if (isLoading) {
                        return const SelectPujariShimmer(); // ← SHIMMER FOR LOADING
                      }
                      //return const SelectPujariShimmer();
                      return data.isEmpty
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextWidget(
                                  textContent: 'No results found',
                                  tStyle: Theme.of(context)
                                      .extension<TextStyleThemeExtension>()!
                                      .regular18!,
                                )
                              ],
                            )
                          : ListView.builder(
                              itemCount: data.length,
                              itemBuilder: (context, index) {
                                final pujari = data[index];
                                return SelectPujariWidget(
                                    lineage: pujari.lineages ?? [],
                                    imagePath: pujari.profilePictureUrl ?? "",
                                    categoryText: pujari.raingCount.toString(),
                                    productName: pujari.purohitName ?? "",
                                    experiance: pujari.experience ?? "",
                                    place: pujari.city ?? "",
                                    pujariContent: pujari,
                                    purohitId: pujari.id ?? 0,
                                    subCategoryId: widget.args.subCategory ?? 0,
                                    dateTime: widget.args.date ?? "",
                                    mode: widget.args.mode ?? "",
                                    bloc: _bloc,
                                    isFavourite: favList.contains(pujari.id),
                                    favTap: () {
                                      final currentId = pujari.id!;
                                      final updatedData = data.map((e) {
                                        if (e.id == currentId) {
                                          return e.copyWith(
                                              favourite:
                                                  !(e.favourite ?? false));
                                        }
                                        return e;
                                      }).toList();
                                      setState(() {
                                        data = updatedData;
                                        favList = updatedData
                                            .where((item) =>
                                                item.favourite == true)
                                            .map((item) => item.id!)
                                            .toList();
                                      });

                                      _bloc.add(
                                          PujariFavOnTap(purohitId: currentId));
                                    });
                              }

                              // itemBuilder: (context, index) {
                              //   return SelectPujariWidget(
                              //     imagePath:
                              //         state.data[index].profilePictureUrl ?? "",
                              //     categoryText:
                              //         state.data[index].raingCount.toString(),
                              //     productName: state.data[index].purohitName ?? "",
                              //     experiance: state.data[index].experience ?? "",
                              //     place: state.data[index].city ?? "",
                              //     pujariContent: state.data[index],
                              //     purohitId: state.data[index].id ?? 0,
                              //     subCategoryId: widget.args.subCategory ?? 0,
                              //     dateTime: widget.args.date ?? "",
                              //     mode: widget.args.mode ?? "",
                              //     bloc: _bloc,
                              //     favTap: () {
                              //       _bloc.add(PujariFavOnTap(
                              //           purohitId: state.data[index].id ?? 0));
                              //     },
                              //   );
                              // },
                              );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      // bottomNavigationBar: Row(
      //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //   children: [
      //     _buildActionButton("Sort", SvgIcons.sortingIcon, () {
      //       _showCustomBottomSheet(
      //           context,
      //           MediaQuery.of(context).size.height / 2 - 60,
      //           ListView.builder(
      //             itemCount: sortingValue.length,
      //             itemBuilder: (context, index) => ListTile(
      //               leading: Container(
      //                 height: 20,
      //                 width: 20,
      //                 decoration: BoxDecoration(
      //                   border: Border.all(color: const Color(0xffcd9738)),
      //                   shape: BoxShape.circle,
      //                 ),
      //                 child: Icon(
      //                   selectedIndex == index ? Icons.circle : null,
      //                   color: const Color(0xffcd9738),
      //                   size: 15,
      //                 ),
      //               ),
      //               title: Text(sortingValue[index]),
      //               onTap: () {
      //                 _bloc = PujariBloc(PujariRepoImpl())
      //                   ..add(
      //                     GetFilteredPujari(
      //                         caste: widget.args.caste,
      //                         mode: widget.args.mode,
      //                         state: widget.args.state,
      //                         date: widget.args.date,
      //                         subCategoryId: widget.args.subCategory),
      //                   );
      //
      //                 setState(() {
      //                   selectedIndex = index;
      //                 });
      //                 context.pop();
      //                 print("..1......$selectedIndex");
      //               },
      //             ),
      //           ),
      //           // PujariSortWidget(
      //           //   selectedIndex: selectedIndex,
      //           // ),
      //           true);
      //     }),
      //     Container(
      //       height: 30,
      //       width: 2,
      //       color: Colors.grey.shade300,
      //     ),
      //     _buildActionButton("Filter", SvgIcons.filterIcon, () {
      //       _showCustomBottomSheet(context, MediaQuery.of(context).size.height,
      //           PujariFilterWidget(
      //         onApply: (filters) {
      //           _bloc = PujariBloc(PujariRepoImpl())
      //             ..add(
      //               GetFilteredPujari(
      //                   caste: widget.args.caste,
      //                   mode: widget.args.mode,
      //                   state: widget.args.state,
      //                   date: widget.args.date,
      //                   subCategoryId: widget.args.subCategory),
      //             );
      //         },
      //       ), false);
      //     }),
      //   ],
      // ),
      // const FilterWidget(),
    );
  }

  Widget _buildActionButton(String label, String icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8.0),
          splashColor: Colors.blueAccent.withOpacity(0.2),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            child: Row(
              children: [
                CustomSvgIcons(icon: icon),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xffAE6F29),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showCustomBottomSheet(
      BuildContext context, double height, Widget widget, bool isSorting) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: isSorting ? true : false,
      barrierColor: isSorting ? null : Colors.white,
      useSafeArea: isSorting ? false : true,
      enableDrag: isSorting ? true : false,
      builder: (BuildContext context) {
        return SizedBox(
            height: height,
            child: Column(
              children: [
                if (isSorting)
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: Container(
                          height: 6.0,
                          width: 60.0,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 30, top: 25, bottom: 7),
                            child: Text(
                              "Sort by",
                              style: Theme.of(context)
                                  .extension<TextStyleThemeExtension>()
                                  ?.bold18!
                                  .copyWith(color: Colors.black, fontSize: 20),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                Expanded(child: widget),
              ],
            ));
      },
    );
  }
}
