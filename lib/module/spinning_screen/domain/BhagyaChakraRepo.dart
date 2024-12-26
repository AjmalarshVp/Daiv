import 'package:daiv/module/spinning_screen/data/model/bhagyachakra_model.dart';

abstract class BhagyaChakraRepo {
  Future<List<BhagyaChakraResponse>> getYourBhagya();
  Future<bool> postYourBhagya(int id);
}
