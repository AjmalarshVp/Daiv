import 'package:daiv/common_import.dart';
import 'package:daiv/config/ui_themes/style/text_style_theme_extension.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/widgets/product_sort_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/constants/routes_name.dart';
import 'package:go_router/go_router.dart';

class StoreSortFilterWidget extends StatefulWidget {
  const StoreSortFilterWidget({super.key});

  @override
  State<StoreSortFilterWidget> createState() => _StoreSortFilterWidgetState();
}

class _StoreSortFilterWidgetState extends State<StoreSortFilterWidget> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildActionButton("Sort", SvgIcons.sortingIcon, () {
          _showCustomBottomSheet(
              context,
              MediaQuery.of(context).size.height / 2 - 60,
              ProductSortWidget(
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
          context.push(Routes.productFilterScreen);
        }),
      ],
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
                                left: 15, top: 25, bottom: 7),
                            child: Text(
                              "Sort by",
                              style: Theme.of(context)
                                  .extension<TextStyleThemeExtension>()
                                  ?.bold18!
                                  .copyWith(color: Colors.black, fontSize: 18),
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
