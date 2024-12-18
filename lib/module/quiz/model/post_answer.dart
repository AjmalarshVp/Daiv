class PostAnswerModel {
  List<Answer> answers;

  PostAnswerModel({
    required this.answers,
  });

  factory PostAnswerModel.fromJson(Map<String, dynamic> json) =>
      PostAnswerModel(
        answers:
            List<Answer>.from(json["answers"].map((x) => Answer.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "answers": List<dynamic>.from(answers.map((x) => x.toJson())),
      };
}

class Answer {
  int questionId;
  String answer;

  Answer({
    required this.questionId,
    required this.answer,
  });

  factory Answer.fromJson(Map<String, dynamic> json) => Answer(
        questionId: json["questionId"],
        answer: json["answer"],
      );

  Map<String, dynamic> toJson() => {
        "questionId": questionId,
        "answer": answer,
      };
}
