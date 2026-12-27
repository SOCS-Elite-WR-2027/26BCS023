import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

enum TtsPlaybackState {
  stopped,
  playing,
  paused,
}

class TtsPlayerService {
  TtsPlayerService() {
    _tts.setCompletionHandler(() {
      state.value = TtsPlaybackState.stopped;
    });
    _tts.setCancelHandler(() {
      state.value = TtsPlaybackState.stopped;
    });
    _tts.setPauseHandler(() {
      state.value = TtsPlaybackState.paused;
    });
    _tts.setContinueHandler(() {
      state.value = TtsPlaybackState.playing;
    });
    _tts.setErrorHandler((_) {
      state.value = TtsPlaybackState.stopped;
    });
  }

  final FlutterTts _tts = FlutterTts();
  final ValueNotifier<TtsPlaybackState> state =
      ValueNotifier<TtsPlaybackState>(TtsPlaybackState.stopped);

  String _currentText = '';

  Future<void> play(String text) async {
    final cleaned = text.trim();
    if (cleaned.isEmpty) return;

    _currentText = cleaned;
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.48);
    state.value = TtsPlaybackState.playing;
    await _tts.speak(cleaned);
  }

  Future<void> pause() async {
    if (state.value != TtsPlaybackState.playing) return;
    await _tts.pause();
    state.value = TtsPlaybackState.paused;
  }

  Future<void> resume() async {
    if (state.value != TtsPlaybackState.paused) return;
    state.value = TtsPlaybackState.playing;
    await _tts.speak(_currentText);
  }

  Future<void> stop() async {
    await _tts.stop();
    state.value = TtsPlaybackState.stopped;
  }

  Future<void> dispose() async {
    await _tts.stop();
    state.dispose();
  }
}
