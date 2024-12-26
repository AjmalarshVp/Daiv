class AstroPrediction {
  final String date;
  final String zodiac;
  final String totalScoreText;
  final String luckyColor;
  final String luckyColorCode;
  final List<int> luckyNumbers;
  final String luckyGem;
  final String luckyGemColorCode;
  final AstroAspect health;
  final AstroAspect money;
  final AstroAspect love;
  final AstroAspect career;

  AstroPrediction({
    required this.date,
    required this.zodiac,
    required this.totalScoreText,
    required this.luckyColor,
    required this.luckyColorCode,
    required this.luckyNumbers,
    required this.luckyGem,
    required this.luckyGemColorCode,
    required this.health,
    required this.money,
    required this.love,
    required this.career,
  });

  factory AstroPrediction.fromJson(Map<String, dynamic> json) {
    return AstroPrediction(
      date: json['date'],
      zodiac: json['zodiac'],
      totalScoreText: json['totalScoreText'],
      luckyColor: json['luckyColor'],
      luckyColorCode: json['luckyColorCode'],
      luckyNumbers: List<int>.from(json['luckyNumbers']),
      luckyGem: json['luckyGem'],
      luckyGemColorCode: json['luckyGemColorCode'],
      health: AstroAspect.fromJson(json['health']),
      money: AstroAspect.fromJson(json['money']),
      love: AstroAspect.fromJson(json['love']),
      career: AstroAspect.fromJson(json['career']),
    );
  }
}

class AstroAspect {
  final int score;
  final String splitResponse;

  AstroAspect({
    required this.score,
    required this.splitResponse,
  });

  factory AstroAspect.fromJson(Map<String, dynamic> json) {
    return AstroAspect(
      score: json['score'],
      splitResponse: json['split_response'],
    );
  }
}
