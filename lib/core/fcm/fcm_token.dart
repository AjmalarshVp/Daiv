import 'package:android_id/android_id.dart';
import 'package:daiv/core/local_storage/secure_storage.dart';
import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/utils/constants/api_end_points.dart';
import 'package:daiv/utils/constants/enums.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'model/fcm_model.dart';

class FcmToken {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  final NetworkService _networkService = NetworkService();

  Future<void> sendFcm() async {
    const androidId = AndroidId();
    String deviceId;
    try {
      deviceId = await androidId.getId() ?? '';
    } catch (e) {
      deviceId = '';
    }

    String platform = getDevicePlatform();

    var token = await messaging.getToken();

    FcmTokenModel fcmTokenModel = FcmTokenModel(
      tokenId: token ?? "",
      deviceId: deviceId,
      deviceType: platform,
    );
    NetworkResponseModel response = await _networkService.post(
      endpoint: ApiEndPoints.addFCMToken,
      data: fcmTokenModel.toJson(),
    );
    if (response.error) {
      return;
    }
    final SecureStorage prefs = SecureStorage();
    await prefs.write(key: SecureStorageEnum.fcmToken.name, value: token);
  }
}
