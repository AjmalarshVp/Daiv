class SaveReportIssue {
  final List<int> helpIds;
  final String otherData;
  final String additionalInfo;

  SaveReportIssue({
    required this.helpIds,
    required this.otherData,
    required this.additionalInfo,
  });

  factory SaveReportIssue.fromJson(Map<String, dynamic> json) {
    return SaveReportIssue(
      helpIds: List<int>.from(json['helpIds']),
      otherData: json['otherData'],
      additionalInfo: json['additionalInfo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'helpIds': helpIds,
      'otherData': otherData,
      'additionalInfo': additionalInfo,
    };
  }
}
