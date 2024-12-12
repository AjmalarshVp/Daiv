import 'package:daiv/module/seva/presentation/widgets/seva_dropdown_widget.dart';

import '../../../../common_import.dart';
import '../../data/book_seva_dropdown.dart';
import 'customexpandable_container.dart';

class BookSevaWidget extends StatefulWidget {


  const BookSevaWidget({Key? key,}) : super(key: key);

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
  };



  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Image.asset(
                "assets/png/Group 3.png",
                width: 20,
                height: 20,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Book Your Desired Seva",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        ...List.generate(dropdownLabels.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 24.0),
            child: CustomExpandableContainer(
              label: dropdownLabels[index],
              initialValue: _dropdownValues[index],
              onChanged: (DropdownOption? newValue) {
                setState(() {
                  _dropdownValues[index] = newValue;
                });
              },
              items: dropdownOptions[dropdownLabels[index]] ?? [],

            ),
          );
        }),
      ],
    );
  }


}

