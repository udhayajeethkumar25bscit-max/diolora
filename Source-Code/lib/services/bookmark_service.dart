import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService extends ChangeNotifier {
  BookmarkService();

  static const _phrasesStorageKey = 'dialora_saved_phrases';
  static const _dialectsStorageKey = 'dialora_favorite_dialects';

  final Set<String> _savedIds = <String>{};
  final Set<String> _favoriteDialectIds = <String>{};
  SharedPreferences? _prefs;

  Set<String> get savedIds => Set.unmodifiable(_savedIds);

  Set<String> get favoriteDialectIds => Set.unmodifiable(_favoriteDialectIds);

  int get count => _savedIds.length;

  int get favoriteDialectCount => _favoriteDialectIds.length;

  bool isSaved(String phraseId) => _savedIds.contains(phraseId);

  bool isDialectFavorite(String regionId) =>
      _favoriteDialectIds.contains(regionId);

  Future<void> load() async {
    _prefs ??= await SharedPreferences.getInstance();
    final storedPhrases =
        _prefs!.getStringList(_phrasesStorageKey) ?? const <String>[];
    final storedDialects =
        _prefs!.getStringList(_dialectsStorageKey) ?? const <String>[];
    _savedIds
      ..clear()
      ..addAll(storedPhrases);
    _favoriteDialectIds
      ..clear()
      ..addAll(storedDialects);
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
}
