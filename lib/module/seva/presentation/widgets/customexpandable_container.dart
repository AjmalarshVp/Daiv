import 'package:daiv/module/seva/presentation/widgets/seva_dropdown_widget.dart';
import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';

import '../../../../common_import.dart';
import '../../data/book_seva_dropdown.dart';

class CustomExpandableContainer extends StatefulWidget {
  final String label;
  final DropdownOption? initialValue;
  final ValueChanged<DropdownOption?> onChanged;
  final List<DropdownOption> items;

  const CustomExpandableContainer({
    required this.label,
    required this.initialValue,
    required this.onChanged,
    required this.items,
  });

  @override
  State<CustomExpandableContainer> createState() =>
      _CustomExpandableContainerState();
}

class _CustomExpandableContainerState extends State<CustomExpandableContainer> {
  bool _isExpanded = false;
  late DropdownOption? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    const double collapsedHeight = 56.0;
    const double optionHeight = 80.0;
    const int maxVisibleOptions = 4;

    double expandedHeight = (widget.items.length * optionHeight).clamp(
      optionHeight,
      maxVisibleOptions * optionHeight,
    );

    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: _isExpanded ? expandedHeight : collapsedHeight,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xFF1E1E1E00),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          // color: Colors.red,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
           crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    _selectedValue != null
                        ? _selectedValue!.title
                        : widget.label,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFF363B4B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  CustomSvgIcons(
                    icon: _isExpanded
                        ? SvgIcons.dropdownexpand
                        : SvgIcons.dropdowncollapse,
                    height: 9,
                    width: 9,
                  ),
                ],
              ),
              if (_isExpanded)
              SizedBox(height: 20,),
              if (_isExpanded)

                Expanded(
                  child: ListView.builder(
                    itemCount: widget.items.length,
                    itemBuilder: (context, index) {
                      final option = widget.items[index];
                      return SevaDropdownWidget(
                        option: option,
                        onAddPressed: () {
                          setState(() {
                            _selectedValue = option;
                            _isExpanded = false;
                            widget.onChanged(_selectedValue);
                          });
                        },
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
