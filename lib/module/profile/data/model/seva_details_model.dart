
import 'dart:convert';

OrderDetails orderDetailsFromJson(String str) => OrderDetails.fromJson(json.decode(str));

String orderDetailsToJson(OrderDetails data) => json.encode(data.toJson());

class OrderDetails {
  TempleDetails? templeDetails;
  List<BookingStatus>? bookingStatuses;
  List<SevaParticipant>? sevaParticipants;
  num? itemTotal;
  num? tax;
  num? mudraSavings;
  num? platformFee;
  num? totalAmount;

  OrderDetails({
    this.templeDetails,
    this.bookingStatuses,
    this.sevaParticipants,
    this.itemTotal,
    this.tax,
    this.mudraSavings,
    this.platformFee,
    this.totalAmount,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) => OrderDetails(
    templeDetails: json["templeDetails"] == null ? null : TempleDetails.fromJson(json["templeDetails"]),
    bookingStatuses: json["bookingStatuses"] == null ? [] : List<BookingStatus>.from(json["bookingStatuses"]!.map((x) => BookingStatus.fromJson(x))),
    sevaParticipants: json["sevaParticipants"] == null ? [] : List<SevaParticipant>.from(json["sevaParticipants"]!.map((x) => SevaParticipant.fromJson(x))),
    itemTotal: json["itemTotal"],
    tax: json["tax"],
    mudraSavings: json["mudraSavings"],
    platformFee: json["platformFee"],
    totalAmount: json["totalAmount"],
  );

  Map<String, dynamic> toJson() => {
    "templeDetails": templeDetails?.toJson(),
    "bookingStatuses": bookingStatuses == null ? [] : List<dynamic>.from(bookingStatuses!.map((x) => x.toJson())),
    "sevaParticipants": sevaParticipants == null ? [] : List<dynamic>.from(sevaParticipants!.map((x) => x.toJson())),
    "itemTotal": itemTotal,
    "tax": tax,
    "mudraSavings": mudraSavings,
    "platformFee": platformFee,
    "totalAmount": totalAmount,
  };
}

class BookingStatus {
  String? status;
  DateTime? date;

  BookingStatus({
    this.status,
    this.date,
  });

  factory BookingStatus.fromJson(Map<String, dynamic> json) => BookingStatus(
    status: json["status"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "date": date?.toIso8601String(),
  };
}

class SevaParticipant {
  String? name;
  String? gotra;
  String? rashi;
  String? nakshatra;

  SevaParticipant({
    this.name,
    this.gotra,
    this.rashi,
    this.nakshatra,
  });

  factory SevaParticipant.fromJson(Map<String, dynamic> json) => SevaParticipant(
    name: json["name"],
    gotra: json["gotra"],
    rashi: json["rashi"],
    nakshatra: json["nakshatra"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "gotra": gotra,
    "rashi": rashi,
    "nakshatra": nakshatra,
  };
}

class TempleDetails {
  int? sevaOrderId;
  int? templeId;
  String? templePhoto;
  String? templeName;
  String? sevaName;
  String? benefits;

  TempleDetails({
    this.sevaOrderId,
    this.templeId,
    this.templePhoto,
    this.templeName,
    this.sevaName,
    this.benefits,
  });

  factory TempleDetails.fromJson(Map<String, dynamic> json) => TempleDetails(
    sevaOrderId: json["sevaOrderId"],
    templeId: json["templeId"],
    templePhoto: json["templePhoto"],
    templeName: json["templeName"],
    sevaName: json["sevaName"],
    benefits: json["benefits"],
  );

  Map<String, dynamic> toJson() => {
    "sevaOrderId": sevaOrderId,
    "templeId": templeId,
    "templePhoto": templePhoto,
    "templeName": templeName,
    "sevaName": sevaName,
    "benefits": benefits,
  };
}


// class OrderDetails {
//   final int? orderId;
//   final String? status;
//   final List<StatusDetail>? statusDetails;
//   final double? amount;
//
//   // Seva-specific
//   final Map<String, dynamic>? customerDetails;
//   final Map<String, dynamic>? deliveryAddress;
//   final int? noOfTickets;
//   final List<dynamic>? participants;
//   final String? orderDate;
//   final bool? videoProvided;
//   final SevaVideo? sevaOrderVideo;
//
//   // Pujari-specific
//   final int? bookingId;
//   final Map<String, dynamic>? purohitDetails;
//   final String? samagriList;
//   final String? address;
//   final double? price;
//   final double? tax;
//   final double? mudraSavings;
//   final double? platformFee;
//   final double? totalAmount;
//
//   OrderDetails({
//     this.orderId,
//     this.status,
//     this.statusDetails,
//     this.amount,
//     this.customerDetails,
//     this.deliveryAddress,
//     this.noOfTickets,
//     this.participants,
//     this.orderDate,
//     this.videoProvided,
//     this.sevaOrderVideo,
//     this.bookingId,
//     this.purohitDetails,
//     this.samagriList,
//     this.address,
//     this.price,
//     this.tax,
//     this.mudraSavings,
//     this.platformFee,
//     this.totalAmount,
//   });
//
//   /// Generic fromJson method
//   factory OrderDetails.fromJson(Map<String, dynamic> json) {
//     if (json.containsKey('orderId')) {
//       // Seva order
//       return OrderDetails.fromSevaJson(json);
//     } else if (json.containsKey('bookingId')) {
//       // Pujari booking
//       return OrderDetails.fromPujariJson(json);
//     } else {
//       throw Exception('Unknown order type');
//     }
//   }
//
//   factory OrderDetails.fromSevaJson(Map<String, dynamic> json) {
//     return OrderDetails(
//       orderId: json['orderId'],
//       status: json['status'],
//       statusDetails: (json['statusDetails'] as List<dynamic>?)
//           ?.map((e) => StatusDetail.fromJson(e))
//           .toList(),
//       amount: (json['amount'] as num?)?.toDouble(),
//       customerDetails: json['customerDetails'],
//       deliveryAddress: json['deliveryAddress'],
//       noOfTickets: json['noOfTickets'],
//       participants: json['participants'],
//       orderDate: json['orderDate'],
//       videoProvided: json['videoProvided'],
//       sevaOrderVideo: json['sevaOrderVideo'] != null
//           ? SevaVideo.fromJson(json['sevaOrderVideo'])
//           : null,
//     );
//   }
//
//   factory OrderDetails.fromPujariJson(Map<String, dynamic> json) {
//     return OrderDetails(
//       bookingId: json['bookingId'],
//       purohitDetails: json['purohitDetails'],
//       samagriList: json['samagriList'],
//       address: json['address'],
//       price: (json['price'] as num?)?.toDouble(),
//       tax: (json['tax'] as num?)?.toDouble(),
//       mudraSavings: (json['mudraSavings'] as num?)?.toDouble(),
//       platformFee: (json['platformFee'] as num?)?.toDouble(),
//       totalAmount: (json['totalAmount'] as num?)?.toDouble(),
//     );
//   }
// }
//
// class StatusDetail {
//   final String? status;
//   final String? date;
//
//   StatusDetail({this.status, this.date});
//
//   factory StatusDetail.fromJson(Map<String, dynamic> json) {
//     return StatusDetail(
//       status: json['status'],
//       date: json['date'],
//     );
//   }
// }
//
// class SevaVideo {
//   final String? fileName;
//   final String? fileType;
//   final String? filePath;
//   final int? fileSizeInBytes;
//   final String? etag;
//
//   SevaVideo({
//     this.fileName,
//     this.fileType,
//     this.filePath,
//     this.fileSizeInBytes,
//     this.etag,
//   });
//
//   factory SevaVideo.fromJson(Map<String, dynamic> json) {
//     return SevaVideo(
//       fileName: json['fileName'],
//       fileType: json['fileType'],
//       filePath: json['filePath'],
//       fileSizeInBytes: json['fileSizeInBytes'],
//       etag: json['etag'],
//     );
//   }
// }

