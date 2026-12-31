class DialectContribution {
  const DialectContribution({
    required this.dialectName,
    required this.region,
    required this.state,
    required this.language,
    required this.sampleWord,
    required this.meaning,
    required this.description,
  });

  final String dialectName;
  final String region;
  final String state;
  final String language;
  final String sampleWord;
  final String meaning;
  final String description;

  Map<String, String> toJson() => <String, String>{
        'dialectName': dialectName,
        'region': region,
        'state': state,
        'language': language,
        'sampleWord': sampleWord,
        'meaning': meaning,
        'description': description,
      };

  factory DialectContribution.fromJson(Map<String, dynamic> json) {
    return DialectContribution(
      dialectName: json['dialectName'] as String? ?? '',
      region: json['region'] as String? ?? '',
      state: json['state'] as String? ?? '',
      language: json['language'] as String? ?? '',
      sampleWord: json['sampleWord'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }
}
