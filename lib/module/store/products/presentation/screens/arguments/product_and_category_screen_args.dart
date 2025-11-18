import 'package:daiv/common_import.dart';

class ProductsCategoryScreenArgs {
  ProductsCategoryScreenArgs(
      {required this.context, this.id, this.productType});

  final BuildContext context;
  final String? productType;
  final int? id;
}
