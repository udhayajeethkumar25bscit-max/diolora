import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:material_ui/material_ui.dart';

class AudioPlaybackService extends ChangeNotifier {
  AudioPlaybackService({FlutterTts? tts}) : _tts = tts ?? FlutterTts() {
    _initHandlers();
  }

  final FlutterTts _tts;
  Timer? _fallbackTimer;
  String? _playingId;
  bool _handlersReady = false;

  String? get playingId => _playingId;

  bool isPlaying(String id) => _playingId == id;

  void _initHandlers() {
    if (_handlersReady) return;
    _handlersReady = true;
    try {
      _tts.setCompletionHandler(_clearPlaying);
      _tts.setCancelHandler(_clearPlaying);
      _tts.setErrorHandler((_) => _clearPlaying());
    } on MissingPluginException {
      // Headless test environment without native TTS channel.
    } catch (_) {
      // Gracefully fall back if platform handler registration fails.
    }
  }

  void _clearPlaying() {
    _fallbackTimer?.cancel();
    _fallbackTimer = null;
    if (_playingId == null) return;
    _playingId = null;
    notifyListeners();
  }

  String _resolveLocale(String? dialectName) {
    final name = (dialectName ?? '').toLowerCase();
    if (name.contains('tamil')) return 'ta-IN';
    if (name.contains('malayalam')) return 'ml-IN';
    if (name.contains('dakhni') || name.contains('urdu')) return 'hi-IN';
    if (name.contains('bhojpuri') || name.contains('hindi')) return 'hi-IN';
    if (name.contains('scots')) return 'en-GB';
    return 'en-US';
  }

  Future<void> toggle(
    String id, {
    String? text,
    String? dialectName,
  }) async {
    if (_playingId == id) {
      await stop();
      return;
    }

    await stop();
    final spoken = (text ?? '').trim();
    if (spoken.isEmpty) return;

    _playingId = id;
    notifyListeners();

    final locale = _resolveLocale(dialectName);
    var usedNativeTts = false;

    try {
      await _tts.setLanguage(locale);
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.0);
      final result = await _tts.speak(spoken);
      usedNativeTts = result == 1;
    } on MissingPluginException {
      usedNativeTts = false;
    } on PlatformException {
      usedNativeTts = false;
    } catch (_) {
      usedNativeTts = false;
    }

    // Safety timer: completes cleanly in test environments or platforms
    // where completion callbacks are not emitted.
    final words = spoken.split(RegExp(r'\s+')).length;
    final durationMs = (1400 + words * 320).clamp(1600, 6000);
    _fallbackTimer?.cancel();
    _fallbackTimer = Timer(
      Duration(milliseconds: usedNativeTts ? durationMs + 2500 : durationMs),
      _clearPlaying,
    );
  }

  Future<void> stop() async {
    _fallbackTimer?.cancel();
    _fallbackTimer = null;
    final hadPlaying = _playingId != null;
    _playingId = null;
    if (hadPlaying) {
      notifyListeners();
    }
    try {
      await _tts.stop();
    } on MissingPluginException {
      // Ignore in widget tests without native TTS channel.
    } catch (_) {
      // Ignore stop failures so UI never gets stuck.
    }
  }

  @override
  void dispose() {
    _fallbackTimer?.cancel();
    _tts.stop();
    super.dispose();
  }
}
