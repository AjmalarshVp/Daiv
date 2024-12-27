class DeleteAccount {
  final List<int> deleteReasonIds;
  final String otherData;

  DeleteAccount({
    required this.deleteReasonIds,
    required this.otherData,
  });

  factory DeleteAccount.fromJson(Map<String, dynamic> json) {
    return DeleteAccount(
      deleteReasonIds: List<int>.from(json['deleteReasonIds']),
      otherData: json['otherData'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'deleteReasonIds': deleteReasonIds,
      'otherData': otherData,
    };
  }
}
