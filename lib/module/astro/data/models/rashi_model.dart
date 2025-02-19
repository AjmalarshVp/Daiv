// class RashiModel {
//   final String rashiName;
//   final String icon;
//
//   RashiModel({required this.rashiName, required this.icon});
// }


class RashiModel {
  final String key;        // Static key for API (doesn't change with language)
  final String rashiName;  // Localized name (changes with language)
  final String icon;       // Icon path

  RashiModel({
    required this.key,
    required this.rashiName,
    required this.icon,
  });
}
