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
import 'package:daiv/module/seva/presentation/widgets/seva_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/search_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DonationListScreen extends StatefulWidget {
  const DonationListScreen({super.key});

  @override
  DonationListScreenState createState() => DonationListScreenState();
}

class DonationListScreenState extends State<DonationListScreen> {
  List<Content> filteredDonationList = [];
  TextEditingController searchController = TextEditingController();
  late final SevaBloc _bloc;
  Set<Content> selectedDonations = {};
  String selectedItemId = '';

  @override
  void initState() {
    super.initState();
    _bloc = SevaBloc(SevaRepositoryImpl())
      ..add(GetAllDonationsEvent('DONATION_CAMPAIGN'));
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void handleSelection(Content seva, bool isSelected) {
    setState(() {
      if (isSelected && selectedDonations.isEmpty) {
        selectedDonations.add(seva);
      } else {
        selectedDonations.remove(seva);
      }
      print('curr donation in $selectedDonations');
    });
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => _bloc,
      child: BlocConsumer<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is AllDonationsFetchedState) {
            filteredDonationList.addAll(state.sevaRes.content);
          }
        },
        builder: (context, state) {
          return CustomScaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              title: appLocalization.selectDonation
            ),
            body: SafeArea(
              child: Column(
                children: [
                  SearchWidget(
                    searchController: searchController,
                    onSearch: (query) {
                      if (state is AllPrasadhamFetchedState) {
                        setState(() {
                          filteredDonationList =
                              state.prasadhamModel.content.where((seva) {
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
                      itemCount: filteredDonationList.length,
                      itemBuilder: (context, index) {
                        final donation = filteredDonationList[index];
                        return SevaModuleWidget(
                          item: donation,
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
                          Routes.templeExploreLandingScreen,
                          extra: TempleExploreArgs(
                            itemId: selectedItemId,
                            item: 'DONATION_CAMPAIGN',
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
