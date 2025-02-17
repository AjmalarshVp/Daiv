import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/language/domain/use_case.dart';
import 'package:daiv/module/tarot/data/tarot_model.dart';
import 'package:daiv/module/tarot/domain/i_tarot_repository.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

final class TarotRepositoryImpl implements ITarotRepository {
  final _networkService = NetworkService();

  @override
  Future<TarotModel> getTarotData({
    required String date,
    bool isText = false,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getTarotData,
      queryParameters: {
        'currentDate': date,
        'tarotType': isText ? 'TEXT' : 'NUMBER',
        'languageCode': await LanguageUseCase().checkIfThereAnyLocale(),
      },
    );
    return TarotModel.fromJson(res.body);
  }

  @override
  Future<bool> postTarotCard(int cardNumber, String date, bool isText) async {
    try {
      final res = await _networkService.put(
        endpoint: ApiEndPoints.putTarotData,
        queryParameters: {
          'currentDate': date,
          'tarotType': isText ? 'TEXT' : 'NUMBER',
          'cardIndex': cardNumber,
          'languageCode': await LanguageUseCase().checkIfThereAnyLocale(),

        },
      );

      if (res.code == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
