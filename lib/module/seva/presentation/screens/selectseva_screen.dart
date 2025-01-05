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
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/data/seva_module.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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

  @override
  void initState() {
    super.initState();
    _bloc = SevaBloc(SevaRepositoryImpl())..add(GetDataBasedOnType('SEVA'));
  }

  void handleSelection(Content seva, bool isSelected) {
    setState(() {
      if (isSelected && selectedSevas.isEmpty) {
        selectedSevas.add(seva);
      } else {
        selectedSevas.remove(seva);
      }
      print('curr sevas in $selectedSevas');
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              title: 'Select Seva',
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
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredSevaList.length,
                      itemBuilder: (context, index) {
                        final seva = filteredSevaList[index];
                        return SevaModuleWidget(
                          item: seva,
                          isSelected: selectedSevas.contains(seva),
                          onSelectionChange: (isSelected) {
                            handleSelection(seva, isSelected);
                          },
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16.0),
                    child: CommonElevatedButton(
                      label: 'Apply',
                      onPressed: () {
                        context.push(
                          Routes.templeExploreLandingScreen,
                          extra: TempleExploreArgs(
                            itemId: selectedSevas.first.itemId.toString(),
                            item: 'SEVA',
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

