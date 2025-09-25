import 'package:daiv/module/home_screen/data/CreateYourMandirModel.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';

import '../data/home_puja_list.dart';
import '../data/home_screen_reel.dart';

abstract interface class IHomeRepository {
  Future<List<HomeBanner>> getBanner();

  Future<CreateYourMandirModel> getYourTempleBanner();

  Future<List<HomeScreenPujaList>> getPujaList();
}
