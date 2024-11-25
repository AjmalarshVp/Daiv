import 'dart:io';

class FcmTokenModel {
  final String tokenId;
  final String deviceId;
  final String deviceType;

  FcmTokenModel({
    required this.tokenId,
    required this.deviceId,
    required this.deviceType,
  });

  Map<String, dynamic> toJson() {
    return {
      "tokenId": tokenId,
      "deviceId": deviceId,
      "deviceType": deviceType,
    };
  }
}

enum DevicePlatform {
  ANDROID,
  IOS,
  UNKNOWN,
}

String getDevicePlatform() {
  if (Platform.isAndroid) {
    return DevicePlatform.ANDROID.name;
  } else if (Platform.isIOS) {
    return DevicePlatform.IOS.name;
  } else {
    return DevicePlatform.UNKNOWN.name;
  }
}
