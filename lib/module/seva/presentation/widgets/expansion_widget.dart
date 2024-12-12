import 'package:daiv/common_import.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';

class CustomExpansionTile extends StatefulWidget {
  final String listTileText;
  final Widget child;
  final Function(bool) onExpansionChanged;

  const CustomExpansionTile({
    super.key,
    required this.listTileText,
    required this.child,
    required this.onExpansionChanged,
  });

  @override
  State<CustomExpansionTile> createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile>
    with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  Duration animationDuration = const Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration: animationDuration,
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isExpanded
                  ?  Colors.grey.shade200
                  // Theme.of(context).primaryColor // Border when expanded
                  : Colors.grey.shade200,
              // const Color(0xff141317), // Border when collapsed
              width: 2.0,
            ),
          ),
          child: ListTile(
            title: Text(widget.listTileText),
            trailing: isExpanded
                ? CustomSvgIcons(
                    icon: SvgIcons.filterIcon,
                  )
                : CustomSvgIcons(
                    icon: SvgIcons.sortingIcon,
                  ),
            onTap: () {
              setState(() {
                isExpanded = !isExpanded;
                widget.onExpansionChanged(isExpanded); // Notify the parent
              });
            },
          ),
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(), // Empty when collapsed
          secondChild: widget.child, // Show children when expanded
          crossFadeState:
              isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: animationDuration,
        ),
      ],
    );
  }
}
