import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/constants/routes_name.dart';
import '../screen/arguments/category_list_args.dart';

class CategoriesList extends StatefulWidget {
  final String selectedCategory;
  final String imagepath;

  CategoriesList({
    required this.selectedCategory,
    required this.imagepath,
  });

  @override
  _CategoriesListState createState() => _CategoriesListState();
}

class _CategoriesListState extends State<CategoriesList> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child:GestureDetector(
        onTap: () {
          context.push(
            Routes.categoryListScreen,
              extra: CategoryListArgs(categoryName: widget.selectedCategory,
          ));
        },
        child: Container(
          height: 120,
          width: 130,
          decoration: const BoxDecoration(
            color: Color(0xFFE6E6E6),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                widget.imagepath,
                height: 32,
                width: 32,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 8),
              Flexible(
                child: Text(
                  widget.selectedCategory,
                  style: const TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Manrope',
                  ),
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
              ),
            ],
          ),
        ),
      ),


    );
  }
}
