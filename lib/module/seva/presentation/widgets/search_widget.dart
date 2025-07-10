import 'package:daiv/utils/common_widgets/custom_svg_icons.dart';
import 'package:daiv/utils/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class SearchWidget extends StatelessWidget {
  final TextEditingController searchController;
  final Function(String) onSearch;

  SearchWidget({required this.searchController, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10, left: 10),
      child: Card(
        child: Container(
          height: 57.h,
          padding: EdgeInsets.symmetric(horizontal: 0),
          decoration: BoxDecoration(
            color: Color(0xffFFF5EF).withOpacity(0.7),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [],
          ),
          child: TextField(
            controller: searchController,
            onChanged: onSearch,
            decoration: InputDecoration(
                hintText: 'Search...',
                hintStyle:
                    const TextStyle(color: Color(0xFF67687C), fontSize: 14),
                border: InputBorder.none,
                prefixIcon: CustomSvgIcons(
                  icon: SvgIcons.searchIcon,
                  height: 20,
                )

                // Icon(Icons.search, color: Color(0xFF67687C)),
                ),
          ),
        ),
      ),
    );
  }
}
