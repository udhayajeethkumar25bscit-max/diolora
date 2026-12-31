class WordContribution {
  const WordContribution({
    required this.dialectName,
    required this.word,
    required this.pronunciation,
    required this.meaning,
    required this.audioReference,
  });

  final String dialectName;
  final String word;
  final String pronunciation;
  final String meaning;
  final String audioReference;

  Map<String, String> toJson() => <String, String>{
        'dialectName': dialectName,
        'word': word,
        'pronunciation': pronunciation,
        'meaning': meaning,
        'audioReference': audioReference,
      };

  factory WordContribution.fromJson(Map<String, dynamic> json) {
    return WordContribution(
      dialectName: json['dialectName'] as String? ?? '',
      word: json['word'] as String? ?? '',
      pronunciation: json['pronunciation'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      audioReference: json['audioReference'] as String? ?? '',
    );
  }
}
