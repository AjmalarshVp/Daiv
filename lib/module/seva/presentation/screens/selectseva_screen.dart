import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/module/seva/presentation/args/seva_arguments.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/models/seva_model.dart';
import 'package:daiv/module/seva/data/args/temple_explore_args.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/module/seva/presentation/args/ecplore_temple_by_id.dart'
    show ExploreTempleById;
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

import '../../data/models/get_temple_by_id.dart';

class SevaListScreen extends StatefulWidget {
  final String itemType;

  const SevaListScreen({super.key, required this.itemType});

  @override
  SevaListScreenState createState() => SevaListScreenState();
}

class SevaListScreenState extends State<SevaListScreen> {
  List<GetTempleByIdContent> filteredSevaList = [];
  Set<GetTempleByIdContent> selectedSevas = {};
  TextEditingController searchController = TextEditingController();
  late final SevaBloc _bloc;
  bool isLoading = false;
  String selectedItemId = '';

  @override
  void initState() {
    super.initState();
    _bloc = SevaBloc(SevaRepositoryImpl())
      ..add(GetDataBasedOnType(widget.itemType));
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
            filteredSevaList.addAll(state.sevaRes.content ?? []);
          }
        },
        builder: (context, state) {
          print(".......itemType.........${widget.itemType}");
          print(".......itemType.........${widget.itemType}");
          print(".......itemType.........${widget.itemType}");
          print(".......itemType.........${widget.itemType}");
          return CustomScaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              title: widget.itemType.isNotEmpty
                  ? '${widget.itemType[0].toUpperCase()}${widget.itemType.substring(1).toLowerCase()}'
                  : '',
            ),
            body: SafeArea(
              child: Column(
                children: [
                  // 🔍 Search bar
                  SearchWidget(
                    searchController: searchController,
                    onSearch: (query) {
                      if (state is SevaDataFetchedState) {
                        setState(() {
                          filteredSevaList = state.sevaRes.content!
                              .where((seva) => seva.name!
                                  .toLowerCase()
                                  .contains(query.toLowerCase()))
                              .toList();
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 10),

                  // 🧩 List / Loading / Empty States
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        // 🔹 Case 1: still loading (before data fetched)
                        if (state is! SevaDataFetchedState) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }

                        // 🔹 Case 2: empty (after fetch, but no results)
                        if (filteredSevaList.isEmpty) {
                          return const Center(
                            child: Text(
                              "No data found",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }

                        // 🔹 Case 3: data available
                        return ListView.builder(
                          itemCount: filteredSevaList.length,
                          itemBuilder: (context, index) {
                            final seva = filteredSevaList[index];
                            return SevaModuleWidget(
                              item: seva,
                              isState: widget.itemType.toUpperCase() == "STATE",
                              selectedItemId: selectedItemId,
                              onSelectionChange: (selectedId) {
                                setState(() {
                                  selectedItemId = selectedId;
                                });
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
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
                      isDisable: selectedItemId.isEmpty,
                      width: MediaQuery.of(context).size.width,
                      onPressed: () {
                        String endpoint = "";
                        switch (widget.itemType.toUpperCase()) {
                          case "SEVA":
                            endpoint = "sevaTemplateId";
                            break;

                          case "DONATION":
                            endpoint = "donationTemplateId";
                            break;

                          case "STATE":
                            endpoint = "stateId";
                            break;

                          default:
                            throw ArgumentError('❌ Unknown itemId: ');
                        }
                        context.push(
                          Routes.allExploreTempleScreen,
                          extra: ExploreTempleById(
                              id: int.parse(selectedItemId), type: endpoint),
                        );
                        // context.push(
                        //   Routes.templeExploreLandingScreen,
                        //   extra: TempleExploreArgs(
                        //     itemId: selectedItemId,
                        //     item: 'SEVA',
                        //   ),
                        // );
                      },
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
