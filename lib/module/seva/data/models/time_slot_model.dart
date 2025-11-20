// // To parse this JSON data, do
// //
// //     final timeSlotModel = timeSlotModelFromJson(jsonString);
//
// import 'dart:convert';
//
// TimeSlotModel timeSlotModelFromJson(String str) => TimeSlotModel.fromJson(json.decode(str));
//
// String timeSlotModelToJson(TimeSlotModel data) => json.encode(data.toJson());
//
// class TimeSlotModel {
//   final List<AvailableSlot>? availableSlot;
//
//   TimeSlotModel({
//     this.availableSlot,
//   });
//
//   factory TimeSlotModel.fromJson(Map<String, dynamic> json) => TimeSlotModel(
//     availableSlot: json["availableSlot"] == null ? [] : List<AvailableSlot>.from(json["availableSlot"]!.map((x) => AvailableSlot.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "availableSlot": availableSlot == null ? [] : List<dynamic>.from(availableSlot!.map((x) => x.toJson())),
//   };
// }
//
// class AvailableSlot {
//   final String? day;
//   final List<Timing>? timings;
//
//   AvailableSlot({
//     this.day,
//     this.timings,
//   });
//
//   factory AvailableSlot.fromJson(Map<String, dynamic> json) => AvailableSlot(
//     day: json["day"],
//     timings: json["timings"] == null ? [] : List<Timing>.from(json["timings"]!.map((x) => Timing.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "day": day,
//     "timings": timings == null ? [] : List<dynamic>.from(timings!.map((x) => x.toJson())),
//   };
// }
//
// class Timing {
//   final String? startTime;
//   final String? endTime;
//
//   Timing({
//     this.startTime,
//     this.endTime,
//   });
//
//   factory Timing.fromJson(Map<String, dynamic> json) => Timing(
//     startTime: json["startTime"],
//     endTime: json["endTime"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "startTime": startTime,
//     "endTime": endTime,
//   };
// }


class TimeSlotModel {
  final List<AvailableSlot>? availableSlot;

  TimeSlotModel({this.availableSlot});

  factory TimeSlotModel.fromJson(Map<String, dynamic> json) => TimeSlotModel(
    availableSlot: (json['availableSlot'] as List)
        .map((e) => AvailableSlot.fromJson(e))
        .toList(),
  );
}

class AvailableSlot {
  final String day;
  final List<Timing> timings;

  AvailableSlot({required this.day, required this.timings});

  factory AvailableSlot.fromJson(Map<String, dynamic> json) => AvailableSlot(
    day: json['day'],
    timings: (json['timings'] as List)
        .map((e) => Timing.fromJson(e))
        .toList(),
  );
}

class Timing {
  final String startTime;
  final String endTime;

  Timing({required this.startTime, required this.endTime});

  factory Timing.fromJson(Map<String, dynamic> json) => Timing(
    startTime: json['startTime'],
    endTime: json['endTime'],
  );
}
