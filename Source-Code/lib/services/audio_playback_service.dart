import 'dart:async';

import 'package:material_ui/material_ui.dart';

class AudioPlaybackService extends ChangeNotifier {
  Timer? _timer;
  String? _playingId;

  String? get playingId => _playingId;

  bool isPlaying(String id) => _playingId == id;

  void toggle(String id, {String? text}) {
    if (_playingId == id) {
      stop();
      return;
    }

    _timer?.cancel();
    _playingId = id;
    notifyListeners();

    final words = (text ?? '').trim().split(RegExp(r'\s+')).length;
    final durationMs = (1400 + words * 320).clamp(1600, 5000);
    _timer = Timer(Duration(milliseconds: durationMs), () {
      _playingId = null;
      notifyListeners();
    });
  }

  void stop() {
    if (_playingId == null && _timer == null) return;
    _timer?.cancel();
    _timer = null;
    _playingId = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
