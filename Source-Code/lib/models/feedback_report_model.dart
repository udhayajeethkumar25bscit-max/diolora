class FeedbackReport {
  const FeedbackReport({
    required this.dialectName,
    required this.category,
    required this.details,
  });

  final String dialectName;
  final String category;
  final String details;

  Map<String, String> toJson() => <String, String>{
        'dialectName': dialectName,
        'category': category,
        'details': details,
      };

  factory FeedbackReport.fromJson(Map<String, dynamic> json) {
    return FeedbackReport(
      dialectName: json['dialectName'] as String? ?? 'General',
      category: json['category'] as String? ?? 'Other',
      details: json['details'] as String? ?? '',
    );
  }
}
