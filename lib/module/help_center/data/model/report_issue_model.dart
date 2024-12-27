class ReportAnIssueModel {
  final int id;
  final String name;
  final String type; // Either "CHECKBOX" or "TEXT_AREA"
  final String languageCode;
  final DateTime createdAt;
  final DateTime? updatedAt;

  ReportAnIssueModel({
    required this.id,
    required this.name,
    required this.type,
    required this.languageCode,
    required this.createdAt,
    this.updatedAt,
  });

  factory ReportAnIssueModel.fromJson(Map<String, dynamic> json) {
    return ReportAnIssueModel(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      languageCode: json['languageCode'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }
}
