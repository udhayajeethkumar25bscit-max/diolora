import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService extends ChangeNotifier {
  BookmarkService();

  static const _storageKey = 'dialora_saved_phrases';
  final Set<String> _savedIds = <String>{};
  SharedPreferences? _prefs;

  Set<String> get savedIds => Set.unmodifiable(_savedIds);

  int get count => _savedIds.length;

  bool isSaved(String phraseId) => _savedIds.contains(phraseId);

  Future<void> load() async {
    _prefs ??= await SharedPreferences.getInstance();
    final stored = _prefs!.getStringList(_storageKey) ?? const <String>[];
    _savedIds
      ..clear()
      ..addAll(stored);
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
    await _prefs!.setStringList(_storageKey, _savedIds.toList(growable: false));
  }
}
