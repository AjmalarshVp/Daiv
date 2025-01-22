class JumbleWordGameModel {
  JumbleWordGameModel({
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.rowCount,
    required this.nextLevel,
    required this.jumbledWords,
    required this.gameCompleted,
    required this.rowIndexAndWordCounts,
  });

  final String? title;
  final String? imageUrl;
  final String? description;
  final num? rowCount;
  final num? nextLevel;
  final List<String> jumbledWords;
  final bool? gameCompleted;
  final List<RowIndexAndWordCount> rowIndexAndWordCounts;

  JumbleWordGameModel copyWith({
    String? title,
    String? imageUrl,
    String? description,
    num? rowCount,
    num? nextLevel,
    List<String>? jumbledWords,
    bool? gameCompleted,
    List<RowIndexAndWordCount>? rowIndexAndWordCounts,
  }) {
    return JumbleWordGameModel(
      title: title ?? this.title,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      rowCount: rowCount ?? this.rowCount,
      nextLevel: nextLevel ?? this.nextLevel,
      jumbledWords: jumbledWords ?? this.jumbledWords,
      gameCompleted: gameCompleted ?? this.gameCompleted,
      rowIndexAndWordCounts:
          rowIndexAndWordCounts ?? this.rowIndexAndWordCounts,
    );
  }

  factory JumbleWordGameModel.fromJson(Map<String, dynamic> json) {
    return JumbleWordGameModel(
      title: json["title"],
      imageUrl: json["imageUrl"],
      description: json["description"],
      rowCount: json["rowCount"],
      nextLevel: json["nextLevel"],
      jumbledWords: json["jumbledWords"] == null
          ? []
          : List<String>.from(json["jumbledWords"]!.map((x) => x)),
      gameCompleted: json["gameCompleted"],
      rowIndexAndWordCounts: json["rowIndexAndWordCounts"] == null
          ? []
          : List<RowIndexAndWordCount>.from(json["rowIndexAndWordCounts"]!
              .map((x) => RowIndexAndWordCount.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "title": title,
        "imageUrl": imageUrl,
        "description": description,
        "rowCount": rowCount,
        "nextLevel": nextLevel,
        "jumbledWords": jumbledWords.map((x) => x).toList(),
        "gameCompleted": gameCompleted,
        "rowIndexAndWordCounts":
            rowIndexAndWordCounts.map((x) => x?.toJson()).toList(),
      };
}

class RowIndexAndWordCount {
  RowIndexAndWordCount({
    required this.rowIndex,
    required this.wordCount,
  });

  final num? rowIndex;
  final num? wordCount;

  RowIndexAndWordCount copyWith({
    num? rowIndex,
    num? wordCount,
  }) {
    return RowIndexAndWordCount(
      rowIndex: rowIndex ?? this.rowIndex,
      wordCount: wordCount ?? this.wordCount,
    );
  }

  factory RowIndexAndWordCount.fromJson(Map<String, dynamic> json) {
    return RowIndexAndWordCount(
      rowIndex: json["rowIndex"],
      wordCount: json["wordCount"],
    );
  }

  Map<String, dynamic> toJson() => {
        "rowIndex": rowIndex,
        "wordCount": wordCount,
      };
}
