import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/pujari/domain/pujari_repo_impl.dart';
import 'package:daiv/module/pujari/presentation/arguments/pujari_screen_args.dart';
import 'package:daiv/module/pujari/presentation/bloc/pujari_bloc.dart';
import 'package:daiv/module/pujari/presentation/widgets/pujari_sort_filter_widget.dart';
import 'package:daiv/module/pujari/presentation/widgets/select_pujari_widget.dart';
import 'package:daiv/utils/common_widgets/custom_app_bar.dart';
import 'package:daiv/utils/common_widgets/custom_scaffold.dart';
import 'package:daiv/utils/common_widgets/custom_text_widget.dart';
import 'package:daiv/utils/constants/assets_path.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectPujariScreen extends StatefulWidget {
  const SelectPujariScreen({super.key, required this.args});

  final PujariScreenArgs args;

  @override
  SelectPujariScreenState createState() => SelectPujariScreenState();
}

class SelectPujariScreenState extends State<SelectPujariScreen> {
  final List<Map<String, String>> products = [
    {
      "image": AssetsPath.ramkishan,
      "text": "4.9 (1205)Ratings",
      "productName": "Ramkishan Ji",
      'experiance': 'Experiance : 8 years',
      'place': 'Bangalore',
    },
    {
      "image": AssetsPath.ramkishan2,
      "text": "4.9 (1205)Ratings",
      "productName": "Ramkishan Ji",
      'experiance': 'Experiance : 8 years',
      'place': 'Pune',
    },
    {
      "image": AssetsPath.ramkishan3,
      "text": "4.9 (1205)Ratings",
      "productName": "Ramkishan Ji",
      "amount": "50",
      'experiance': 'Experiance : 8 years',
      'place': 'Bangalore',
    },
    {
      "image": AssetsPath.ramkishan4,
      "text": "4.9 (1205) Ratings",
      "productName": "Ramkishan Ji",
      'experiance': 'Experiance: 8 years',
      'place': 'Pune',
    },
    {
      "image": AssetsPath.ramkishan2,
      "text": "4.9 (1205) Ratings",
      "productName": "Ramkishan Ji",
      'experiance': 'Experiance: 8 years',
      'place': 'Mumbai',
    },
    {
      "image": AssetsPath.ramkishan4,
      "text": "4.9 (1205)Ratings",
      "productName": "Ramkishan Ji",
      'experiance': 'Experiance: 8 years',
      'place': 'Bangalore',
    }
  ];
  late PujariBloc _bloc;

  @override
  void initState() {
    _bloc = PujariBloc(PujariRepoImpl())
      ..add(
        GetFilteredPujari(
          caste: widget.args.caste,
          mode: widget.args.mode,
          state: widget.args.state,
          date: widget.args.date,
        ),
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
            padding: const EdgeInsets.only(top: 8, left: 8, right: 8),
            child: BlocProvider(
              create: (context) => _bloc,
              child: SizedBox(
                height: 700.h,
                child: BlocBuilder<PujariBloc, PujariState>(
                  builder: (context, state) {
                    if (state is FilteredPujariState) {
                      if (state.data.isEmpty) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextWidget(
                              textContent: 'No results found',
                              tStyle: Theme.of(context)
                                  .extension<TextStyleThemeExtension>()!
                                  .medium20!,
                            )
                          ],
                        );
                      }
                      return GridView.builder(
                          itemCount: state.data.length,
                          shrinkWrap: true,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.6,
                            crossAxisSpacing: 5,
                            mainAxisSpacing: 5,
                          ),
                          itemBuilder: (context, index) {
                            return SelectPujariWidget(
                              imagePath: state.data[index].profilePictureUrl,
                              categoryText:
                                  state.data[index].raingCount.toString(),
                              productName: state.data[index].purohitName,
                              experiance: state.data[index].experience,
                              place: state.data[index].city,
                            );
                          });
                    } else {
                      return const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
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
      ),
      bottomNavigationBar: const FilterWidget(),
    );
  }
}
