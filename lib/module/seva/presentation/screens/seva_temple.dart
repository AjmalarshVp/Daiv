import 'package:daiv/config/navigation_routes/router_config.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/favourites/presentation/widgets/productitem_widget.dart';
import 'package:daiv/module/seva/arguments/seva_arguments.dart';
import 'package:daiv/module/seva/bloc/seva_bloc.dart';
import 'package:daiv/module/seva/data/seva_temple_screen_args.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/domain/seva_repository_impl.dart';
import 'package:daiv/utils/common_widgets/custom_border_widget.dart';
import 'package:daiv/utils/common_widgets/custom_button.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/common_widgets/custom_app_bar.dart';
import '../../../../utils/common_widgets/custom_svg_icons.dart';
import '../../../../utils/constants/routes_name.dart';
import '../../data/explore_temple.dart';
import '../../data/temple_details.dart';
import '../widgets/book_seva_widget.dart';
import '../widgets/donation_items_widget.dart';
import '../widgets/temple_details_widget.dart';
import '../widgets/temple_widgets.dart';

class SevaTempleScreen extends StatefulWidget {
  final SevaTempleScreenArgs sevaArgs;

  const SevaTempleScreen({super.key, required this.sevaArgs});

  @override
  State<SevaTempleScreen> createState() => _SevaTempleScreenState();
}

class _SevaTempleScreenState extends State<SevaTempleScreen> {
  double totalAmount = 3600.0;
  bool isExpanded = false;

  void _toggleBottomSheet() {
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  @override
  void initState() {
    // if (widget.sevaArgs.filterValue.isNotEmpty) {}
    super.initState();
  }

  TempleWithSevasModel? templeWithSevas;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.extension<TextStyleThemeExtension>()!;
    final size = MediaQuery.sizeOf(context);
    return BlocProvider(
      create: (context) => SevaBloc(SevaRepositoryImpl())
        ..add(
          GetSevaByTempleEvent(
            item: widget.sevaArgs.itemType,
            templeId: widget.sevaArgs.temple.templeId.toString(),
          ),
        ),
      child: BlocConsumer<SevaBloc, SevaState>(
        listener: (context, state) {
          if (state is TempleSevaDataLoadedState) {
            templeWithSevas = state.templeData;
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              title: widget.sevaArgs.temple.templeName ?? '',
            ),
            body: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      TempleImage(
                        templeImages: [
                          widget.sevaArgs.temple.templeThumbnailUrl ?? ''
                        ],
                      ),
                      const SizedBox(height: 5),
                      if (templeWithSevas != null)
                        Column(
                          children: [
                            TempleDetailsWidget(
                              temple: templeWithSevas!,
                              onJoinPressed: () {},
                            ),
                            const SizedBox(height: 5),
                            if (templeWithSevas!.sevas.isNotEmpty)
                              Card(
                                elevation: 3,
                                margin: EdgeInsets.all(8),
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Seva',
                                        style:
                                            style.regular14lightGrey?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      10.hGap,
                                      Text('Bhajan Seva', style: style.bold14),
                                      5.hGap,
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.network(
                                          templeWithSevas!
                                                  .sevas.first.thumbnailUrl ??
                                              '',
                                          width: 60,
                                          height: 60,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      5.hGap,
                                      Text.rich(
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        TextSpan(
                                          text: 'Description: ',
                                          style: style.bold12,
                                          children: [
                                            TextSpan(
                                              text: templeWithSevas!
                                                  .sevas.first.description,
                                              style: style.regular12?.copyWith(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      10.hGap,
                                      Text('Resource Provided:',
                                          style: style.bold14),
                                      Text(
                                        '${templeWithSevas?.sevas.first.itemName} will be provided',
                                      ),
                                      10.hGap,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            '₹ ${templeWithSevas?.sevas.first.price}',
                                            style: style.bold16,
                                          ),
                                          GradientBorderContainer(
                                            width: 117,
                                            height: 32,
                                            padding: EdgeInsets.all(8),
                                            gradientColors: [
                                              Color(0xFFFFEAAE),
                                              Color(0xFFCD9738)
                                            ],
                                            child: Text('Add'),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        )
                      else
                        const Center(child: CircularProgressIndicator())
                    ],
                  ),
                ),
              ],
            ),
            bottomNavigationBar: BlocBuilder<SevaBloc, SevaState>(
              builder: (context, state) {
                String amount = state is ProceedButtonState ? state.amount : "";
                List<Map<String, int>> donationList =
                    state is ProceedButtonState ? state.donationList : [];

                return donationList.isNotEmpty
                    ? Container(
                        height: 100.0,
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 6.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(
                                        '₹ ${amount}',
                                        style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      GestureDetector(
                                        onTap: _toggleBottomSheet,
                                        child: Icon(
                                          isExpanded
                                              ? Icons.keyboard_arrow_up
                                              : Icons.keyboard_arrow_down,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '${donationList.length} Items',
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.grey),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CommonElevatedButton(
                                  label: 'Proceed',
                                  color: Colors.white,
                                  width: 200,
                                  height: 55,
                                  onPressed: () {
                                    context.push(Routes.newDetailsScreen);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : Container(
                        height: 90,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 3),
                          child: CommonElevatedButton(
                            label: 'Proceed',
                            bgColor: Colors.grey,
                            onPressed: () {},
                          ),
                        ),
                      );
              },
            ),
          );
        },
      ),
    );
  }
}
