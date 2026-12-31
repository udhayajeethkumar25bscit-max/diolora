import 'package:material_ui/material_ui.dart';

class DialectPhrase {
  const DialectPhrase({
    required this.id,
    required this.regionId,
    required this.dialectName,
    required this.expression,
    required this.pronunciation,
    required this.standardForm,
    required this.englishMeaning,
    required this.example,
    required this.category,
  });

  final String id;
  final String regionId;
  final String dialectName;
  final String expression;
  final String pronunciation;
  final String standardForm;
  final String englishMeaning;
  final String example;
  final String category;
}

class DialectRegion {
  const DialectRegion({
    required this.id,
    required this.name,
    required this.language,
    required this.region,
    required this.macroRegion,
    required this.state,
    required this.speakers,
    required this.description,
    required this.highlightWord,
    required this.accentColor,
    required this.phrases,
  });

  final String id;
  final String name;
  final String language;
  final String region;
  final String macroRegion;
  final String state;
  final String speakers;
  final String description;
  final String highlightWord;
  final Color accentColor;
  final List<DialectPhrase> phrases;
}
