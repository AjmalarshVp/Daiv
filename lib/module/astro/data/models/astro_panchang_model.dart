// class AstroPanchang {
//   final String day;
//   final String date;
//   final String tithi;
//   final String nakshatra;
//   final String paksha;
//   final String karma;
//   final String yoga;
//   final SunMoonPosition sunPosition;
//   final SunMoonPosition moonPosition;
//   final String rahuKaal;
//   final String gulikaKaal;
//   final AmritKaal? amritKaal;
//   final String? brahmaMuhurta;
//
//   AstroPanchang({
//     required this.day,
//     required this.date,
//     required this.tithi,
//     required this.nakshatra,
//     required this.paksha,
//     required this.karma,
//     required this.yoga,
//     required this.sunPosition,
//     required this.moonPosition,
//     required this.rahuKaal,
//     required this.gulikaKaal,
//     this.amritKaal,
//     this.brahmaMuhurta,
//   });
//
//   factory AstroPanchang.fromJson(Map<String, dynamic> json) {
//     return AstroPanchang(
//       day: json['day'],
//       date: json['date'],
//       tithi: json['tithi'],
//       nakshatra: json['nakshatra'],
//       paksha: json['paksha'],
//       karma: json['karma'],
//       yoga: json['yoga'],
//       sunPosition: SunMoonPosition.fromJson(json['sunPosition']),
//       moonPosition: SunMoonPosition.fromJson(json['moonPosition']),
//       rahuKaal: json['rahuKaal'],
//       gulikaKaal: json['gulikaKaal'],
//       amritKaal: json['amritKaal'] != null
//           ? AmritKaal.fromJson(json['amritKaal'])
//           : null,
//       brahmaMuhurta: json['brahmaMuhurta'],
//     );
//   }
// }


class AstroPanchang {
  final String day;
  final String date;
  final String tithi;
  final String nakshatra;
  final String paksha;
  final String karma;
  final String yoga;
  final SunMoonPosition sunPosition;
  final SunMoonPosition moonPosition;
  final String rahuKaal;
  final String gulikaKaal;
  final AmritKaal? amritKaal;
  final Map<String, String>? brahmaMuhurta; // Change this to a Map

  AstroPanchang({
    required this.day,
    required this.date,
    required this.tithi,
    required this.nakshatra,
    required this.paksha,
    required this.karma,
    required this.yoga,
    required this.sunPosition,
    required this.moonPosition,
    required this.rahuKaal,
    required this.gulikaKaal,
    this.amritKaal,
    this.brahmaMuhurta,
  });

  factory AstroPanchang.fromJson(Map<String, dynamic> json) {
    return AstroPanchang(
      day: json['day'],
      date: json['date'],
      tithi: json['tithi'],
      nakshatra: json['nakshatra'],
      paksha: json['paksha'],
      karma: json['karma'],
      yoga: json['yoga'],
      sunPosition: SunMoonPosition.fromJson(json['sunPosition']),
      moonPosition: SunMoonPosition.fromJson(json['moonPosition']),
      rahuKaal: json['rahuKaal'],
      gulikaKaal: json['gulikaKaal'],
      amritKaal: json['amritKaal'] != null
          ? AmritKaal.fromJson(json['amritKaal'])
          : null,
      brahmaMuhurta: json['brahmaMuhurta'] != null
          ? {
        'start': json['brahmaMuhurta']['start'],
        'end': json['brahmaMuhurta']['end'],
      }
          : null,
    );
  }
}






class SunMoonPosition {
  final String start;
  final String end;

  SunMoonPosition({required this.start, required this.end});

  factory SunMoonPosition.fromJson(Map<String, dynamic> json) {
    return SunMoonPosition(
      start: json['start'],
      end: json['end'],
    );
  }
}

class AmritKaal {
  final String start;
  final String end;

  AmritKaal({required this.start, required this.end});

  factory AmritKaal.fromJson(Map<String, dynamic> json) {
    return AmritKaal(
      start: json['start'],
      end: json['end'],
    );
  }
}
