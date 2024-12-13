import 'package:daiv/module/seva/presentation/widgets/seva_category_widget.dart';
import 'package:daiv/module/seva/presentation/widgets/seva_dropdown_widget.dart';

import '../../../../common_import.dart';
import '../../data/book_seva_dropdown.dart';
import 'customexpandable_container.dart';
import 'expansion_widget.dart';

class BookSevaWidget extends StatefulWidget {
  const BookSevaWidget({
    Key? key,
  }) : super(key: key);

  @override
  State<BookSevaWidget> createState() => _BookSevaWidgetState();
}

class _BookSevaWidgetState extends State<BookSevaWidget> {
  List<DropdownOption?> _dropdownValues = [null, null, null];
  List<String> dropdownLabels = ['Donation', 'Prasadam', 'Seva'];

  final Map<String, List<DropdownOption>> dropdownOptions = {
    'Donation': [
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Anna Daanam',
        minAmount: '800',
      ),
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Books',
        minAmount: '800',
      ),
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Clothes',
        minAmount: '800',
      ),
    ],
    'Prasadam': [
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Prasadam 1',
        minAmount: '500',
      ),
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Prasadam 2',
        minAmount: '1000',
      ),
    ],
    'Seva': [
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Seva 1',
        minAmount: '1500',
      ),
      DropdownOption(
        image: 'assets/png/annadaan.png',
        title: 'Seva 2',
        minAmount: '2000',
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 5, right: 10),
          child: CommonSeeMoreListTile(
            txt: 'Book Your Desired Seva',
            isSeeMore: false,
            onTap: () {},
          ),
        ),
        const SizedBox(height: 20),
        _buildDropdownContainer('Donation', DropdownWidgetType.SevaDropdown),
        _buildDropdownContainer('Prasadam', DropdownWidgetType.PrasadamDropdown),
        _buildDropdownContainer('Seva', DropdownWidgetType.SevaDropdown),
      ],
    );
  }

  Widget _buildDropdownContainer(String label, DropdownWidgetType dropdownType) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: CustomExpandableContainer(
        label: label,
        initialValue: _dropdownValues[dropdownLabels.indexOf(label)],
        onChanged: (DropdownOption? newValue) {
          setState(() {
            _dropdownValues[dropdownLabels.indexOf(label)] = newValue;
          });
        },
        items: dropdownOptions[label] ?? [],
        dropdownType: dropdownType,
      ),
    );
  }
}
