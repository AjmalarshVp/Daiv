import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/seva/data/available_temple_item_model.dart';
import 'package:daiv/module/seva/data/seva_model.dart' as seva;
import 'package:daiv/module/seva/data/temple_with_prasadhams_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/domain/i_seva_repository.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

final class SevaRepositoryImpl implements ISevaRepository {
  final _networkService = NetworkService();

  @override
  Future<seva.SevaModel> getItemsByType({required String itemType}) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByItem,
      queryParameters: {
        'itemType': itemType,
      },
    );
    return seva.SevaModel.fromJson(res.body);
  }

  @override
  Future<AvailableTypeTempleModel> getTemplesByItemId({
    required String itemId,
    required String itemType,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getTemplesByItem,
      queryParameters: {
        'itemType': itemType,
        'itemId': itemId,
      },
    );
    return AvailableTypeTempleModel.fromJson(res.body);
  }

  @override
  Future<TempleWithSevasModel> getTempleSevasByTempleId({
    required String templeId,
    required String item,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByTemple,
      queryParameters: {
        'templeId': templeId,
        'itemType': item,
      },
    );
    return TempleWithSevasModel.fromJson(res.body);
  }

  @override
  Future<TempleWithPrasadhamsModel> getTemplePrasadhamsByTempleId({
    required String templeId,
    required String item,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByTemple,
      queryParameters: {
        'templeId': templeId,
        'itemType': item,
      },
    );
    return TempleWithPrasadhamsModel.fromJson(res.body);
  }

  @override
  Future<bool> orderSeva({
    required String sevaId,
    required List<CheckOutAddressModel> participants,
    required String name,
    required String addressLine1,
    required String country,
    required String sevaDate,
    required String countryCode,
    required String phoneNumber,
  }) async {
    final res = await _networkService.post(
      endpoint: ApiEndPoints.orderSeva,
      data: {
        'sevaId': sevaId,
        'participants': participants.map((e) => e.toJson()).toList(),
        'address': {
          'name': name,
          // 'phoneNumber': phoneNumber,
          'addressLine1': addressLine1,
          // 'city': city,
          // 'state': state,
          'country': country,
          // 'pinCode': pinCode,
        },
        'sevaDate': sevaDate,
        'countryCode': countryCode,
        'phoneNumber': phoneNumber,
      },
    );
    return res.code == 200 || res.code == 201;
  }
}
