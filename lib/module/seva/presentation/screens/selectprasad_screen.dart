import 'package:daiv/module/seva/presentation/args/seva_arguments.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/models/seva_model.dart';
import 'package:daiv/module/seva/data/args/temple_explore_args.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../data/models/get_deiti_id.dart';
import '../args/ecplore_temple_by_id.dart';

class DeitiesListScreen extends StatefulWidget {
  const DeitiesListScreen({super.key});

  @override
  DeitiesListScreenState createState() => DeitiesListScreenState();
}

class DeitiesListScreenState extends State<DeitiesListScreen> {
  List<DietyByidContent> filteredPrasadaList = [];
  TextEditingController searchController = TextEditingController();
  late final SevaBloc _bloc;
  String selectedItemId = '';

  @override
  void initState() {
    super.initState();
    _bloc = SevaBloc(SevaRepositoryImpl())..add(GetAllDietyEvent());
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Set<DietyByidContent> selectedPrasadhams = {};

  // void handleSelection(Content seva, bool isSelected) {
  //   setState(() {
  //     if (isSelected && selectedPrasadhams.isEmpty) {
  //       selectedPrasadhams.add(seva);
  //     } else {
  //       selectedPrasadhams.remove(seva);
  //     }
  //     print('curr prasadh in $selectedPrasadhams');
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => _bloc,
      child: BlocConsumer<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is AllDeityFetchedState) {
            filteredPrasadaList.addAll(state.diety.content ?? []);
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              title: appLocalization.deity,
            ),
            body: SafeArea(
              child: Column(
                children: [
                  SearchWidget(
                    searchController: searchController,
                    onSearch: (query) {
                      if (state is AllDeityFetchedState) {
                        setState(() {
                          filteredPrasadaList =
                              state.diety.content!.where((seva) {
                            return seva.dietyName!
                                .toLowerCase()
                                .contains(query.toLowerCase());
                          }).toList();
                        });
                      }
                    },
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredPrasadaList.length,
                      itemBuilder: (context, index) {
                        final prasadham = filteredPrasadaList[index];
                        return SevaDeityWidget(
                          item: prasadham,
                          selectedItemId: selectedItemId,
                          onSelectionChange: (selectedId) {
                            setState(() {
                              selectedItemId = selectedId;
                            });
                          },
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: CommonElevatedButton(
                      label: appLocalization.apply,
                      isDisable: selectedItemId.isEmpty,
                      onPressed: () {
                        context.push(
                          Routes.allExploreTempleScreen,
                          extra: ExploreTempleById(
                              id: null, type: null, diety: selectedItemId),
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
