import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/seva/arguments/seva_arguments.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/seva_model.dart';
import 'package:daiv/module/seva/data/temple_explore_args.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SevaListScreen extends StatefulWidget {
  const SevaListScreen({super.key});

  @override
  SevaListScreenState createState() => SevaListScreenState();
}

class SevaListScreenState extends State<SevaListScreen> {
  List<Content> filteredSevaList = [];
  Set<Content> selectedSevas = {};
  TextEditingController searchController = TextEditingController();
  late final SevaBloc _bloc;
  bool isLoading = false;
  String selectedItemId = '';

  @override
  void initState() {
    super.initState();
    _bloc = SevaBloc(SevaRepositoryImpl())..add(GetDataBasedOnType('SEVA'));
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => _bloc,
      child: BlocConsumer<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is SevaDataFetchedState) {
            filteredSevaList.addAll(state.sevaRes.content);
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              title: appLocalization.selectSeva,
            ),
            body: SafeArea(
              child: Column(
                children: [
                  SearchWidget(
                    searchController: searchController,
                    onSearch: (query) {
                      if (state is SevaDataFetchedState) {
                        setState(() {
                          filteredSevaList =
                              state.sevaRes.content.where((seva) {
                            return seva.itemName!
                                .toLowerCase()
                                .contains(query.toLowerCase());
                          }).toList();
                        });
                      }
                    },
                  ),
                  if (filteredSevaList.isNotEmpty)
                    Expanded(
                      child: ListView.builder(
                        itemCount: filteredSevaList.length,
                        itemBuilder: (context, index) {
                          final seva = filteredSevaList[index];
                          return SevaModuleWidget(
                            item: seva,
                            selectedItemId: selectedItemId,
                            onSelectionChange: (selectedId) {
                              setState(() {
                                selectedItemId = selectedId;
                              });
                            },
                          );
                        },
                      ),
                    )
                  else
                    const Center(child: CircularProgressIndicator()),


                   // 110.hGap,
                ],
              ),
            ),

            floatingActionButtonLocation:
            FloatingActionButtonLocation.centerFloat,
            bottomNavigationBar: Container(
              color: Colors.transparent,
              child: Container(
                height: 110.h,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(15),
                        topLeft: Radius.circular(15)),
                    color: Colors.white),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: CommonElevatedButton(
                      width: MediaQuery.of(context).size.width,
                      onPressed: () {},
                      label: appLocalization.apply,
                    ),
                  ),
                ),
              ),
            ),
            // floatingActionButtonLocation:
            //     FloatingActionButtonLocation.centerDocked,
            // floatingActionButton: Padding(
            //   padding: const EdgeInsets.all(16.0),
            //   child: CommonElevatedButton(
            //     label: appLocalization.apply,
            //     isDisable: selectedItemId.isEmpty,
            //     onPressed: () {
            //       context.push(
            //         Routes.templeExploreLandingScreen,
            //         extra: TempleExploreArgs(
            //           itemId: selectedItemId,
            //           item: 'SEVA',
            //         ),
            //       );
            //     },
            //   ),
            // ),
          );
        },
      ),
    );
  }
}
