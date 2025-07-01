class BookingPooja {
  final int price;
  final String availabilityMode;
  final int purohitId;
  final int selectedPujaId;
  final String purohitSamagriStatus;
  final String bookingAddress;
  final String samagriDetails;
  final String pujaDescription;
  final String specialInstructions;
  final String bookingDate;

  BookingPooja({
    required this.price,
    required this.availabilityMode,
    required this.purohitId,
    required this.selectedPujaId,
    required this.purohitSamagriStatus,
    required this.bookingAddress,
    required this.samagriDetails,
    required this.pujaDescription,
    required this.specialInstructions,
    required this.bookingDate,
  });

  factory BookingPooja.fromJson(Map<String, dynamic> json) {
    return BookingPooja(
      price: json['price'],
      availabilityMode: json['availabilityMode'],
      purohitId: json['purohitId'],
      selectedPujaId: json['selectedPujaId'],
      purohitSamagriStatus: json['purohitSamagriStatus'],
      bookingAddress: json['bookingAddress'],
      samagriDetails: json['samagriDetails'],
      pujaDescription: json['pujaDescription'],
      specialInstructions: json['specialInstructions'],
      bookingDate: json['bookingDate'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'price': price,
      'availabilityMode': availabilityMode,
      'purohitId': purohitId,
      'selectedPujaId': selectedPujaId,
      'purohitSamagriStatus': purohitSamagriStatus,
      'bookingAddress': bookingAddress,
      'samagriDetails': samagriDetails,
      'pujaDescription': pujaDescription,
      'specialInstructions': specialInstructions,
      'bookingDate': bookingDate,
    };
  }
}
