class ReviewModel {
  final List<ReviewAndFeedback> reviewAndFeedbacks;
  final num? rating;
  final int feedbacksCount;
  final int pageNumber;
  final int pageSize;
  final int totalElements;
  final int totalPages;
  final bool lastPage;

  ReviewModel({
    required this.reviewAndFeedbacks,
    required this.rating,
    required this.feedbacksCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
    required this.lastPage,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
        reviewAndFeedbacks: List<ReviewAndFeedback>.from(
            json["feedbacks"].map((x) => ReviewAndFeedback.fromJson(x))),
        rating: json["rating"],
        feedbacksCount: json["feedbacksCount"],
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        totalElements: json["totalElements"],
        totalPages: json["totalPages"],
        lastPage: json["lastPage"],
      );
}

class ReviewAndFeedback {
  final String name;
  final String? profilePicUrl;
  final int rating;
  final List<String> images;
  final String comments;

  ReviewAndFeedback({
    required this.name,
    required this.profilePicUrl,
    required this.rating,
    required this.images,
    required this.comments,
  });
  factory ReviewAndFeedback.fromJson(Map<String, dynamic> json) =>
      ReviewAndFeedback(
        name: json["name"] ?? '',
        profilePicUrl: json["profilePicUrl"],
        rating: json["rating"],
        images: List<String>.from(json["images"].map((x) => x)),
        comments: json["comments"],
      );
}
