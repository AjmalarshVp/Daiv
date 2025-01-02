import 'package:daiv/module/seva/arguments/seva_arguments.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_dropdown_widget.dart';

import '../../../../common_import.dart';
import '../../data/book_seva_dropdown.dart';
import 'customexpandable_container.dart';
import 'expansion_widget.dart';

class BookSevaWidget extends StatefulWidget {
  final SevaArgs args;

  const BookSevaWidget({
    super.key,
    required this.args,
  });

  @override
  State<BookSevaWidget> createState() => _BookSevaWidgetState();
}

class _BookSevaWidgetState extends State<BookSevaWidget> {
  final List<DropdownOption?> _dropdownValues = [null, null, null];
  final List<String> _dropdownLabels = ['Donation', 'Prasadam', 'Seva'];
  final List<String> _filterValues = [];

  final Map<String, List<DropdownOption>> _dropdownOptions = {
    'Donation': [
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Anna Daanam',
        minAmount: '800',
        description: '',
      ),
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Books',
        minAmount: '800',
        description: '',
      ),
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Clothes',
        minAmount: '800',
        description: '',
      ),
    ],
    'Prasadam': [
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Anna Daanam',
        minAmount: '800',
        description:
            ' Description: The Meenakshi Temple complex is literally a city – one of the largest of its kind in India and undoubtedly one of the oldest too. ',
      ),
    ],
    'Seva': [
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Anna Daanam',
        minAmount: '800',
        description: '',
      ),
    ],
  };

  @override
  void initState() {
    super.initState();
    // _filterValues = widget.args.filterValue.isNotEmpty
    //     ? widget.args.filterValue
    //     : _dropdownLabels;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        const SizedBox(height: 20),
        ..._filterValues.map((label) {
          final dropdownType = _getDropdownType(label);
          return _buildDropdownContainer(label, dropdownType);
        }).toList(),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: CommonSeeMoreListTile(
        txt: 'Book Your Desired Seva',
        isSeeMore: false,
        onTap: () {},
      ),
    );
  }

  Widget _buildDropdownContainer(
      String label, DropdownWidgetType dropdownType) {
    final int labelIndex = _dropdownLabels.indexOf(label);
    final int filterIndex = _filterValues.indexOf(label);
    final DropdownOption? initialValue =
        filterIndex != -1 ? _dropdownValues[filterIndex] : null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: CustomExpandableContainer(
        label: label,
        initialValue: initialValue,
        onChanged: (DropdownOption? newValue) {
          setState(() {
            _dropdownValues[labelIndex] = newValue;
          });
        },
        items: _dropdownOptions[label] ?? [],
        dropdownType: dropdownType,
        isFilter: true,
      ),
    );
  }

  DropdownWidgetType _getDropdownType(String label) {
    print(label);
    switch (label) {
      case 'Donation':
        return DropdownWidgetType.DonationDropDowm;
      case 'Prasadam':
        return DropdownWidgetType.PrasadamDropdown;
      case 'Seva':
        return DropdownWidgetType.SevaDropdown;
      default:
        return DropdownWidgetType.DonationDropDowm;
    }
  }
}
