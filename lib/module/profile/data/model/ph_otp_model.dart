class PhOtpSent {
  final String message;
  final int expiredInSec;
  final String status;

  PhOtpSent({required this.message, required this.expiredInSec, required this.status});

  factory PhOtpSent.fromJson(Map<String, dynamic> json) {
    return PhOtpSent(
      message: json['message'] ?? '',
      expiredInSec: json['expiredInSec'] ?? 0,
      status: json['status'] ?? '',
    );
  }
}
