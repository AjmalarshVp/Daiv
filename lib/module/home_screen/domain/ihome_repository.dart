import 'package:daiv/module/home_screen/data/banner_model.dart';

abstract interface class IHomeRepository {
  Future<List<HomeBanner>> getBanner();

}
