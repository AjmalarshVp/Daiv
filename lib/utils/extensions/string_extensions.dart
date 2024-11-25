import 'dart:ui';

extension CustomString on String {
  String get firstLetterUpperCase => this[0] + substring(1).toLowerCase();
}

extension TypeCast on Future<String?> {
  Future<bool> toBool() async {
    final val = await this;
    return val == 'true';
  }

  Future<int?> toInt() async {
    final val = await this;
    return int.tryParse(val ?? '');
  }
}

extension HexColor on String {
  Color toColor() {
    String hex = replaceAll('#', '0xff');

    return Color(int.parse(hex));
  }
}
