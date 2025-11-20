class PujaOrderDetails {
  int? bookingId;
  int? pujaParentId;
  String? pujaTitle;
  String? pujaThumbnail;
  String? availabilityMode;
  String? pujaType;
  int? noOfMembers;
  bool cancelled;

  DateTime? pujaStartDate;
  DateTime? pujaEndDate;
  double? paidAmount;
  DateTime? bookingDate;
  String? daivContactNumber;

  String? whatsappLink;

  List<SpecialPujaBookingStatue>? specialPujaBookingStatues;
  String? bookingAddress;
  List<Attendee>? attendees;

  PujaOrderDetails({
    this.bookingId,
    this.pujaParentId,
    this.pujaTitle,
    this.pujaThumbnail,
    this.availabilityMode,
    this.pujaType,
    this.noOfMembers,
    this.pujaStartDate,
    this.pujaEndDate,
    this.paidAmount,
    this.bookingDate,
    this.daivContactNumber,
    this.whatsappLink,
    this.specialPujaBookingStatues,
    this.bookingAddress,
    this.attendees,
    required this.cancelled,
  });

  factory PujaOrderDetails.fromJson(Map<String, dynamic> json) =>
      PujaOrderDetails(
        bookingId: json["bookingId"],
        pujaParentId: json["pujaParentId"],
        pujaTitle: json["pujaTitle"],
        cancelled: json["cancelled"],
        pujaThumbnail: json["pujaThumbnail"],
        availabilityMode: json["availabilityMode"],
        pujaType: json["pujaType"],
        noOfMembers: json["noOfMembers"],
        pujaStartDate: json["pujaStartDate"] == null
            ? null
            : DateTime.parse(json["pujaStartDate"]),
        pujaEndDate: json["pujaEndDate"] == null
            ? null
            : DateTime.parse(json["pujaEndDate"]),
        paidAmount: json["paidAmount"],
        bookingDate: json["bookingDate"] == null
            ? null
            : DateTime.parse(json["bookingDate"]),
        daivContactNumber: json["daivContactNumber"],
        whatsappLink: json["whatsappLink"],
        specialPujaBookingStatues: json["specialPujaBookingStatues"] == null
            ? []
            : List<SpecialPujaBookingStatue>.from(
                json["specialPujaBookingStatues"]!
                    .map((x) => SpecialPujaBookingStatue.fromJson(x))),
        bookingAddress: json["bookingAddress"],
        attendees: json["attendees"] == null
            ? []
            : List<Attendee>.from(
                json["attendees"]!.map((x) => Attendee.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "bookingId": bookingId,
        "cancelled": cancelled,
        "pujaParentId": pujaParentId,
        "pujaTitle": pujaTitle,
        "pujaThumbnail": pujaThumbnail,
        "availabilityMode": availabilityMode,
        "pujaType": pujaType,
        "noOfMembers": noOfMembers,
        "pujaStartDate":
            "${pujaStartDate!.year.toString().padLeft(4, '0')}-${pujaStartDate!.month.toString().padLeft(2, '0')}-${pujaStartDate!.day.toString().padLeft(2, '0')}",
        "pujaEndDate":
            "${pujaEndDate!.year.toString().padLeft(4, '0')}-${pujaEndDate!.month.toString().padLeft(2, '0')}-${pujaEndDate!.day.toString().padLeft(2, '0')}",
        "paidAmount": paidAmount,
        "bookingDate":
            "${bookingDate!.year.toString().padLeft(4, '0')}-${bookingDate!.month.toString().padLeft(2, '0')}-${bookingDate!.day.toString().padLeft(2, '0')}",
        "daivContactNumber": daivContactNumber,
        "whatsappLink": whatsappLink,
        "specialPujaBookingStatues": specialPujaBookingStatues == null
            ? []
            : List<dynamic>.from(
                specialPujaBookingStatues!.map((x) => x.toJson())),
        "bookingAddress": bookingAddress,
        "attendees": attendees == null
            ? []
            : List<dynamic>.from(attendees!.map((x) => x.toJson())),
      };
}

class Attendee {
  int? id;
  String? name;
  String? gotra;
  String? rashi;
  String? nakshatra;

  Attendee({
    this.id,
    this.name,
    this.gotra,
    this.rashi,
    this.nakshatra,
  });

  factory Attendee.fromJson(Map<String, dynamic> json) => Attendee(
        id: json["id"],
        name: json["name"],
        gotra: json["gotra"],
        rashi: json["rashi"],
        nakshatra: json["nakshatra"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "gotra": gotra,
        "rashi": rashi,
        "nakshatra": nakshatra,
      };
}

class SpecialPujaBookingStatue {
  String? bookingStatus;
  bool? currentStatus;
  DateTime? date;

  SpecialPujaBookingStatue({
    this.bookingStatus,
    this.currentStatus,
    this.date,
  });

  factory SpecialPujaBookingStatue.fromJson(Map<String, dynamic> json) =>
      SpecialPujaBookingStatue(
        bookingStatus: json["bookingStatus"],
        currentStatus: json["currentStatus"],
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
      );

  Map<String, dynamic> toJson() => {
        "bookingStatus": bookingStatus,
        "currentStatus": currentStatus,
        "date":
            "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
      };
}
