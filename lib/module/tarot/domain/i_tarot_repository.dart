import 'package:daiv/module/tarot/data/tarot_model.dart';

abstract interface class ITarotRepository {
  Future<TarotModel> getTarotData({required String date, bool isText = false});

  Future<bool> postTarotCard(int cardNumber, String date, bool isText);
}
