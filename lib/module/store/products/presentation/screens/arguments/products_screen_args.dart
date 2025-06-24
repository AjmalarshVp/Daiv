import 'package:daiv/common_import.dart';

class ProductsScreenArgs {
  ProductsScreenArgs(
      {required this.context,
      required this.subCategoryId,
      required this.name,
      required this.category});

  final int subCategoryId;
  final String name;
  final BuildContext context;
  final int category;
}
