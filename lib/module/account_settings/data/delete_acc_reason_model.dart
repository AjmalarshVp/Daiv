class DeleteReason {
  final int id;
  final String reason;
  final String type;
  final String languageCode;
  final DateTime createdAt;

  DeleteReason({
    required this.id,
    required this.reason,
    required this.type,
    required this.languageCode,
    required this.createdAt,
  });

  factory DeleteReason.fromJson(Map<String, dynamic> json) {
    return DeleteReason(
      id: json['id'],
      reason: json['reason'],
      type: json['type'],
      languageCode: json['languageCode'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
