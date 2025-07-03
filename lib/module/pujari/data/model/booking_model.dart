class BookingRequest {
  final int purohitId;
  final int subCategoryId;
  final String samagriStatus;
  final String dateTime;
  final String availabilityMode;

  BookingRequest({
    required this.purohitId,
    required this.subCategoryId,
    required this.samagriStatus,
    required this.dateTime,
    required this.availabilityMode,
  });

  Map<String, dynamic> toJson() {
    return {
      'purohitId': purohitId,
      'subCategoryId': subCategoryId,
      'samagriStatus': samagriStatus,
      'dateTime': dateTime,
      'availabilityMode': availabilityMode,
    };
  }

  factory BookingRequest.fromJson(Map<String, dynamic> json) {
    return BookingRequest(
      purohitId: json['purohitId'],
      subCategoryId: json['subCategoryId'],
      samagriStatus: json['samagriStatus'],
      dateTime: json['dateTime'],
      availabilityMode: json['availabilityMode'],
    );
  }
}
