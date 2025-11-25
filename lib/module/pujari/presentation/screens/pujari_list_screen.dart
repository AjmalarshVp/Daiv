import 'package:daiv/module/pujari/domain/pujari_repo_impl.dart';
import 'package:daiv/module/pujari/presentation/arguments/puja_details_args.dart';
import 'package:daiv/module/pujari/presentation/arguments/puja_list_args.dart';
import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
import 'package:daiv/module/pujari/presentation/widgets/pujari_card_widget.dart';
import 'package:daiv/module/pujari/presentation/widgets/pujari_sort_filter_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PujariListLandingScreen extends StatefulWidget {
  const PujariListLandingScreen({super.key, required this.args});

  final PujaListArgs args;

  @override
  PujariListLandingScreenState createState() => PujariListLandingScreenState();
}

class PujariListLandingScreenState extends State<PujariListLandingScreen> {
  late PujariBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = PujariBloc(PujariRepoImpl())
      ..add(GetPujariSubCategory(id: widget.args.id));
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: widget.args.categoryName,
      ),
      body: SafeArea(
        child: Container(
          // decoration: const BoxDecoration(
          //   image: DecorationImage(
          //     image: AssetImage(AssetsPath.bg),
          //     fit: BoxFit.cover,
          //   ),
          // ),
          child: BlocProvider(
            create: (context) => _bloc,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: BlocBuilder<PujariBloc, PujariState>(
                builder: (context, state) {
                  if (state is PujariSubCategoryState) {
                    return GridView.builder(
                        padding: EdgeInsets.only(top: 5.h),
                        itemCount: state.data.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: 5,
                          mainAxisSpacing: 5,
                        ),
                        itemBuilder: (context, index) {
                          return PujariCardWidget(
                            assets: state.data[index].thumbnailUrl,
                            title: state.data[index].subcategoryName,
                            onTap: () {
                              context.push(
                                Routes.pujariDetailScreen,
                                extra: PoojaDetailArgs(
                                  pujaType: state.data[index].subcategoryName,
                                  imagePath: state.data[index].thumbnailUrl,
                                  id: state.data[index].id,
                                ),
                              );
                            },
                            onButtonTap: () {},
                            price: state.data[index].startingPrice.toDouble(),
                          );
                        });
                  } else {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 25.h,
                        ),
                        CircularProgressIndicator(),
                      ],
                    );
                  }
                },
              ),
            ),
          ),
        ),
      ),
      // bottomNavigationBar: const FilterWidget(),
    );
  }
}
