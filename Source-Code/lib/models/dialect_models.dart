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

class DialectWord {
  const DialectWord({
    required this.word,
    required this.pronunciation,
    required this.meaning,
    required this.partOfSpeech,
  });

  final String word;
  final String pronunciation;
  final String meaning;
  final String partOfSpeech;
}

class DialectRegion {
  const DialectRegion({
    required this.id,
    required this.name,
    required this.language,
    required this.region,
    required this.macroRegion,
    required this.state,
    required this.coordinates,
    required this.mapX,
    required this.mapY,
    required this.speakers,
    required this.description,
    required this.history,
    required this.culturalContext,
    required this.culturalHighlights,
    required this.pronunciationNotes,
    required this.sampleWords,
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
  final String coordinates;
  final double mapX;
  final double mapY;
  final String speakers;
  final String description;
  final String history;
  final String culturalContext;
  final List<String> culturalHighlights;
  final List<String> pronunciationNotes;
  final List<DialectWord> sampleWords;
  final String highlightWord;
  final Color accentColor;
  final List<DialectPhrase> phrases;
}
