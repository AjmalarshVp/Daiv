import 'package:daiv/module/store/cart/presentation/bloc/cart_bloc.dart';
import 'package:daiv/module/store/categories/data/model/categories_model.dart';
import 'package:daiv/module/store/categories/domain/repositories/category_api_impl.dart';
import 'package:daiv/module/store/categories/presentation/bloc/category/category_bloc.dart';
import 'package:daiv/module/store/categories/presentation/bloc/sub_category/sub_category_bloc.dart';
import 'package:daiv/module/store/categories/presentation/screens/arguments/more_categories_screen.dart';
import 'package:daiv/module/store/categories/presentation/widget/category_list_widget.dart';
import 'package:daiv/module/store/categories/presentation/widget/more_categories_widget.dart';
import 'package:daiv/module/store/products/presentation/screens/arguments/products_screen_args.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../landing_page/data/model/samagiri_model.dart';
import '../../../landing_page/domain/repository/store_landing_page_api_impl.dart';
import '../../../landing_page/presentation/bloc/banner/banner_bloc.dart'
    show BannerBloc, BannerState, GetSamaGri, SamaGriList;
import '../../../products/presentation/screens/products_and_category_screen.dart';

class MoreCategoriesScreen extends StatefulWidget {
  const MoreCategoriesScreen({super.key, required this.args});

  final MoreCategoriesScreenArgs args;

  @override
  MoreCategoriesScreenState createState() => MoreCategoriesScreenState();
}

class MoreCategoriesScreenState extends State<MoreCategoriesScreen> {
  ValueNotifier<SelectedCategoryModel> selectedCategory =
      ValueNotifier(const SelectedCategoryModel(id: 0, type: ""));

  // ValueNotifier<int> selectedCategory = ValueNotifier(-1);
  late CategoryBloc categoryBloc;
  late BannerBloc _bannerBloc;
  List<ProductCategory>? productCategories = [];
  bool isSamaGriLoading = true;

  @override
  void initState() {
    _bannerBloc = BannerBloc(storeLandingApi: StoreLandingApiImpl())
      ..add(GetSamaGri());
    categoryBloc = CategoryBloc(categoryApi: CategoryApiImpl())
      ..add(GetCategories());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(title: 'Categories'),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => _bannerBloc),
          BlocProvider(create: (BuildContext context) => categoryBloc),
          // CategoryBloc(categoryApi: CategoryApiImpl());
          //   ..add(GetCategories())),
          BlocProvider(
              create: (BuildContext context) =>
                  SubCategoryBloc(categoryApi: CategoryApiImpl())),
          BlocProvider.value(
              value: BlocProvider.of<CartBloc>(widget.args.context)),
        ],
        child: BlocListener<BannerBloc, BannerState>(
          listener: (context, state) {
            if (state is SamaGriList) {
              isSamaGriLoading = false;
              final filteredCategories = state.productCategories;
              productCategories = filteredCategories
                      ?.where((e) =>
                          (e.productType ?? "").toLowerCase() !=
                          "PUJA_KIT".toLowerCase())
                      .toList() ??
                  [];
              if (productCategories != null && productCategories!.isNotEmpty) {
                selectedCategory.value = SelectedCategoryModel(
                  id: productCategories?.first.id ?? 0,
                  type: productCategories?.first.productType ?? "",
                );
              }

              if (state.productCategories != null &&
                  state.productCategories!.isNotEmpty) {
                BlocProvider.of<SubCategoryBloc>(context).add(GetSubCategories(
                    categoryId: state.productCategories!.first.id ?? 0));
              }
            }
          },
          child:
              BlocBuilder<BannerBloc, BannerState>(builder: (context, state) {
            // if (state is Categories) {
            //   List<Category> content = state.data.content;
            //
            //   if (content.isNotEmpty) {
            //     selectedCategory.value = content[0].categoryId;
            //
            //     BlocProvider.of<SubCategoryBloc>(context).add(
            //         GetSubCategories(categoryId: content.first.categoryId));
            //   }

            return SafeArea(
                child: isSamaGriLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : productCategories != null && productCategories!.isNotEmpty
                        ? Padding(
                            padding: EdgeInsets.only(top: 20.h),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: productCategories!.length,
                                    itemBuilder: (context, index) {
                                      return ValueListenableBuilder<
                                              SelectedCategoryModel>(
                                          valueListenable: selectedCategory,
                                          builder:
                                              (buildContext, value, child) {
                                            return GestureDetector(
                                              onTap: () {
                                                selectedCategory.value =
                                                    SelectedCategoryModel(
                                                  id: productCategories![index]
                                                          .id ??
                                                      0,
                                                  type:
                                                      productCategories![index]
                                                              .productType ??
                                                          "",
                                                );

                                                BlocProvider.of<
                                                            SubCategoryBloc>(
                                                        context)
                                                    .add(GetSubCategories(
                                                        categoryId:
                                                            productCategories![
                                                                        index]
                                                                    .id ??
                                                                0));
                                              },
                                              child: MoreCategoryPage(
                                                imagePath:
                                                    productCategories![index]
                                                            .iconUrl ??
                                                        "",
                                                text: productCategories![index]
                                                        .name ??
                                                    "",
                                                isSelected: value.id ==
                                                        productCategories![
                                                                index]
                                                            .id &&
                                                    value.type ==
                                                        productCategories![
                                                                index]
                                                            .productType, // Update selection
                                              ),
                                            );
                                          });
                                    },
                                  ),
                                ),
                                Container(
                                  color:
                                      const Color(0xFFCFCFCF).withOpacity(0.4),
                                  height: double.infinity,
                                  width: 1,
                                ),
                                16.wGap,
                                Expanded(
                                  flex: 2,
                                  child: BlocBuilder<SubCategoryBloc,
                                          SubCategoryState>(
                                      builder: (context, state) {
                                    if (state is SubCategories) {
                                      return Container(
                                        alignment: Alignment.topLeft,
                                        child: GridView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          gridDelegate:
                                              const SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 3,
                                            mainAxisSpacing: 10,
                                            crossAxisSpacing: 10,
                                            childAspectRatio: 1,
                                          ),
                                          itemCount: state.data.content.length,
                                          itemBuilder: (context, index) {
                                            return GestureDetector(
                                              onTap: () {
                                                context.push(
                                                    Routes.productsScreen,
                                                    extra: ProductsScreenArgs(
                                                        subCategoryId: state
                                                            .data
                                                            .content[index]
                                                            .subCategoryId,
                                                        name: state
                                                            .data
                                                            .content[index]
                                                            .subCategoryName,
                                                        context:
                                                            widget.args.context,
                                                        category:
                                                            selectedCategory
                                                                    .value.id ??
                                                                0));
                                              },
                                              child: CategoriesList(
                                                selectedCategory: state
                                                    .data
                                                    .content[index]
                                                    .subCategoryName,
                                                imagePath: state
                                                    .data.content[index].icon,
                                              ),
                                            );
                                          },
                                        ),
                                      );
                                    } else {
                                      return Container();
                                    }
                                  }),
                                ),
                                16.wGap,
                              ],
                            ),
                          )
                        : Center(
                            child: Text("No item Found"),
                          ));
            // }
            // return Container();
          }),
        ),
      ),
    );
  }
}
