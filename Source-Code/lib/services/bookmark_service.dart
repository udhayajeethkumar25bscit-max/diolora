import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/contribution_model.dart';
import '../models/feedback_report_model.dart';
import '../models/word_contribution_model.dart';

class BookmarkService extends ChangeNotifier {
  BookmarkService();

  static const _phrasesStorageKey = 'dialora_saved_phrases';
  static const _dialectsStorageKey = 'dialora_favorite_dialects';
  static const _activitiesStorageKey = 'dialora_completed_activities';
  static const _contributionsStorageKey = 'dialora_dialect_contributions';
  static const _wordContributionsStorageKey = 'dialora_word_contributions';
  static const _feedbackStorageKey = 'dialora_feedback_reports';

  final Set<String> _savedIds = <String>{};
  final Set<String> _favoriteDialectIds = <String>{};
  final List<String> _completedActivities = <String>[];
  final List<DialectContribution> _contributions = <DialectContribution>[];
  final List<WordContribution> _wordContributions = <WordContribution>[];
  final List<FeedbackReport> _feedbackReports = <FeedbackReport>[];
  SharedPreferences? _prefs;

  Set<String> get savedIds => Set.unmodifiable(_savedIds);

  Set<String> get favoriteDialectIds => Set.unmodifiable(_favoriteDialectIds);

  List<String> get completedActivities =>
      List.unmodifiable(_completedActivities);

  List<DialectContribution> get contributions =>
      List.unmodifiable(_contributions);

  List<WordContribution> get wordContributions =>
      List.unmodifiable(_wordContributions);

  List<FeedbackReport> get feedbackReports =>
      List.unmodifiable(_feedbackReports);

  int get count => _savedIds.length;

  int get favoriteDialectCount => _favoriteDialectIds.length;

  int get completedActivityCount => _completedActivities.length;

  int get contributionCount => _contributions.length;

  int get wordContributionCount => _wordContributions.length;

  int get feedbackReportCount => _feedbackReports.length;

  bool isSaved(String phraseId) => _savedIds.contains(phraseId);

  bool isDialectFavorite(String regionId) =>
      _favoriteDialectIds.contains(regionId);

  Future<void> load() async {
    _prefs ??= await SharedPreferences.getInstance();
    final storedPhrases =
        _prefs!.getStringList(_phrasesStorageKey) ?? const <String>[];
    final storedDialects =
        _prefs!.getStringList(_dialectsStorageKey) ?? const <String>[];
    final storedActivities =
        _prefs!.getStringList(_activitiesStorageKey) ?? const <String>[];
    final storedContributions =
        _prefs!.getStringList(_contributionsStorageKey) ?? const <String>[];
    final storedWords =
        _prefs!.getStringList(_wordContributionsStorageKey) ?? const <String>[];
    final storedReports =
        _prefs!.getStringList(_feedbackStorageKey) ?? const <String>[];
    _savedIds
      ..clear()
      ..addAll(storedPhrases);
    _favoriteDialectIds
      ..clear()
      ..addAll(storedDialects);
    _completedActivities
      ..clear()
      ..addAll(storedActivities);
    _contributions
      ..clear()
      ..addAll(
        storedContributions.map(
          (raw) => DialectContribution.fromJson(
            jsonDecode(raw) as Map<String, dynamic>,
          ),
        ),
      );
    _wordContributions
      ..clear()
      ..addAll(
        storedWords.map(
          (raw) => WordContribution.fromJson(
            jsonDecode(raw) as Map<String, dynamic>,
          ),
        ),
      );
    _feedbackReports
      ..clear()
      ..addAll(
        storedReports.map(
          (raw) => FeedbackReport.fromJson(
            jsonDecode(raw) as Map<String, dynamic>,
          ),
        ),
      );
    notifyListeners();
  }

  Future<void> toggle(String phraseId) async {
    if (_savedIds.contains(phraseId)) {
      _savedIds.remove(phraseId);
    } else {
      _savedIds.add(phraseId);
    }
    notifyListeners();
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setStringList(
      _phrasesStorageKey,
      _savedIds.toList(growable: false),
    );
  }

  Future<void> toggleDialectFavorite(String regionId) async {
    if (_favoriteDialectIds.contains(regionId)) {
      _favoriteDialectIds.remove(regionId);
    } else {
      _favoriteDialectIds.add(regionId);
    }
    notifyListeners();
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setStringList(
      _dialectsStorageKey,
      _favoriteDialectIds.toList(growable: false),
    );
  }

  Future<void> recordActivity(String entry) async {
    _completedActivities.insert(0, entry);
    if (_completedActivities.length > 20) {
      _completedActivities.removeRange(20, _completedActivities.length);
    }
    notifyListeners();
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setStringList(
      _activitiesStorageKey,
      _completedActivities.toList(growable: false),
    );
  }

  Future<void> addContribution(DialectContribution contribution) async {
    _contributions.insert(0, contribution);
    _completedActivities.insert(
      0,
      'Contributed • ${contribution.dialectName}',
    );
    if (_completedActivities.length > 20) {
      _completedActivities.removeRange(20, _completedActivities.length);
    }
    notifyListeners();
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setStringList(
      _contributionsStorageKey,
      _contributions
          .map((item) => jsonEncode(item.toJson()))
          .toList(growable: false),
    );
    await _prefs!.setStringList(
      _activitiesStorageKey,
      _completedActivities.toList(growable: false),
    );
  }

  Future<void> addWordContribution(WordContribution contribution) async {
    _wordContributions.insert(0, contribution);
    _completedActivities.insert(
      0,
      'Submitted Word • ${contribution.word}',
    );
    if (_completedActivities.length > 20) {
      _completedActivities.removeRange(20, _completedActivities.length);
    }
    notifyListeners();
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setStringList(
      _wordContributionsStorageKey,
      _wordContributions
          .map((item) => jsonEncode(item.toJson()))
          .toList(growable: false),
    );
    await _prefs!.setStringList(
      _activitiesStorageKey,
      _completedActivities.toList(growable: false),
    );
  }

  Future<void> addFeedbackReport(FeedbackReport report) async {
    _feedbackReports.insert(0, report);
    _completedActivities.insert(
      0,
      'Feedback • ${report.dialectName}',
    );
    if (_completedActivities.length > 20) {
      _completedActivities.removeRange(20, _completedActivities.length);
    }
    notifyListeners();
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setStringList(
      _feedbackStorageKey,
      _feedbackReports
          .map((item) => jsonEncode(item.toJson()))
          .toList(growable: false),
    );
    await _prefs!.setStringList(
      _activitiesStorageKey,
      _completedActivities.toList(growable: false),
    );
  }
}
