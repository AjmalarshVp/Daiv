import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/seva_filter/presentation/bloc/seva_filter_bloc.dart';
import 'package:daiv/module/seva_filter/presentation/screen/widgets/sort_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'filter_widget.dart';

class FilterAndSortingWidget extends StatefulWidget {
  const FilterAndSortingWidget({super.key});

  @override
  State<FilterAndSortingWidget> createState() => _FilterAndSortingWidgetState();
}

class _FilterAndSortingWidgetState extends State<FilterAndSortingWidget> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SevaFilterBloc(),
      child: Scaffold(
        backgroundColor: Colors.white,
        floatingActionButton: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildActionButton("Sort", SvgIcons.sortingIcon, () {
                _showCustomBottomSheet(
                    context,
                    MediaQuery.of(context).size.height / 2 - 60,
                    SortWidget(
                      selectedIndex: selectedIndex,
                    ),
                    true);
              }),
              Container(
                height: 30,
                width: 2,
                color: Colors.grey.shade300,
              ),
              _buildActionButton("Filter", SvgIcons.filterIcon, () {
                _showCustomBottomSheet(context,
                    MediaQuery.of(context).size.height, FilterWidget(), false);
              }),
            ],
          ),
        ),
      ),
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
