import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'donation_card.dart';

class Seva {
  final String? itemName;
  final double? price;

  Seva({this.itemName, this.price});
}

class DonationList extends StatefulWidget {
  final List<Seva> sevas;
  final void Function(Seva? selectedSeva)? onSelectionChanged;

  const DonationList({
    super.key,
    required this.sevas,
    this.onSelectionChanged,
  });

  @override
  State<DonationList> createState() => _DonationListState();
}

class _DonationListState extends State<DonationList> {
  int? selectedIndex;
  int? lastTapTime;
  int? doubleTapCandidate;

  void onItemPressed(int index) {
    final currentTime = DateTime.now().millisecondsSinceEpoch;

    if (selectedIndex == index &&
        doubleTapCandidate == index &&
        currentTime - (lastTapTime ?? 0) < 500) {
      // Double tap: deselect
      setState(() {
        selectedIndex = null;
      });
      widget.onSelectionChanged?.call(null);
    } else {
      setState(() {
        selectedIndex = index;
        lastTapTime = currentTime;
        doubleTapCandidate = index;
      });
      widget.onSelectionChanged?.call(widget.sevas[index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;

    return Expanded(
      child: ListView.builder(
        itemCount: widget.sevas.length,
        itemBuilder: (context, index) {
          final seva = widget.sevas[index];
          final isSelected = selectedIndex == index;
          final isDisabled = selectedIndex != null && selectedIndex != index;

          return DonationItemCard(
            title: appLocalization.seva,
            itemName: seva.itemName ?? 'Seva',
            amount: '₹ ${seva.price?.toStringAsFixed(2) ?? '0'}',
            isSelected: isSelected,
            isDisabled: isDisabled,
            onAddMorePressed: () => onItemPressed(index),
          );
        },
      ),
    );
  }
}
