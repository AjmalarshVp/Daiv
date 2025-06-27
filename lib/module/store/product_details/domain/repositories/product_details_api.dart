import 'package:daiv/module/store/product_details/data/model/product_details_model.dart';

abstract class ProductDetailsApi {
  Future<ProductDetailsModel> getProductDetails(int productId,String productType);
}
