class SevaBookingRequest {
  final int sevaId;
  final List<Participant> participants;
  final String sevaDate;
  final SevaStartTime startTime;
  final String countryCode;
  final String phoneNumber;

  SevaBookingRequest({
    required this.sevaId,
    required this.participants,
    required this.sevaDate,
    required this.startTime,
    required this.countryCode,
    required this.phoneNumber,
  });

  factory SevaBookingRequest.fromJson(Map<String, dynamic> json) {
    return SevaBookingRequest(
      sevaId: json['sevaId'],
      participants: (json['participants'] as List)
          .map((e) => Participant.fromJson(e))
          .toList(),
      sevaDate: json['sevaDate'],
      startTime: SevaStartTime.fromJson(json['startTime']),
      countryCode: json['countryCode'],
      phoneNumber: json['phoneNumber'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sevaId': sevaId,
      'participants': participants.map((e) => e.toJson()).toList(),
      'sevaDate': sevaDate,
      'startTime': startTime.toJson(),
      'countryCode': countryCode,
      'phoneNumber': phoneNumber,
    };
  }
}

class Participant {
  final String name;
  final String gotra;
  final String rashi;
  final String nakshatra;

  Participant({
    required this.name,
    required this.gotra,
    required this.rashi,
    required this.nakshatra,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      name: json['name'],
      gotra: json['gotra'],
      rashi: json['rashi'],
      nakshatra: json['nakshatra'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'gotra': gotra,
      'rashi': rashi,
      'nakshatra': nakshatra,
    };
  }
}

class SevaStartTime {
  final int hour;
  final int minute;
  final int second;
  final int nano;

  SevaStartTime({
    required this.hour,
    required this.minute,
    required this.second,
    required this.nano,
  });

  factory SevaStartTime.fromJson(Map<String, dynamic> json) {
    return SevaStartTime(
      hour: json['hour'],
      minute: json['minute'],
      second: json['second'],
      nano: json['nano'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hour': hour,
      'minute': minute,
      'second': second,
      'nano': nano,
    };
  }
}
