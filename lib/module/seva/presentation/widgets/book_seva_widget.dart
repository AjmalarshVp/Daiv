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
        ExpansionTileWithBorder(
          listTileText: 'Donation',
          // onExpansionChanged: (bool) {},
          child: Container(
            height: 300,
            color: Colors.white,
            child: ListView.builder(
              itemCount: 3,
              itemBuilder: (context, index) => SevaDropdownWidget(
                option: dropdownOptions["Donation"]![0],
                onAddPressed: () {},
              ),
            ),
          ),

          // Column(
          //   children: [
          //     ...List.generate(dropdownLabels.length, (index) {
          //       return Padding(
          //         padding: const EdgeInsets.only(bottom: 24.0),
          //         child: CustomExpandableContainer(
          //           label: dropdownLabels[index],
          //           initialValue: _dropdownValues[index],
          //           onChanged: (DropdownOption? newValue) {
          //             setState(() {
          //               _dropdownValues[index] = newValue;
          //             });
          //           },
          //           items: dropdownOptions[dropdownLabels[index]] ?? [],
          //         ),
          //       );
          //     })
          //   ],
          // ),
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
