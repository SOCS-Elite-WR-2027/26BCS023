import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

enum TtsPlaybackState {
  stopped,
  playing,
  paused,
}

/// Controls text-to-speech playback with Play, Pause, Resume and Stop.
///
/// Text is split into short chunks so playback can be paused and resumed
/// without restarting the whole document. A single shared instance keeps
/// multiple result cards from speaking at the same time.
class TtsPlayerService {
  TtsPlayerService({FlutterTts? tts}) : _tts = tts ?? FlutterTts() {
    _tts.setCompletionHandler(_handleChunkComplete);
    _tts.setCancelHandler(_handleCancelled);
    _tts.setErrorHandler((_) => _handleCancelled());
    _tts.setPauseHandler(() {});
    _tts.setContinueHandler(() {});
  }

  /// Shared player used by all result cards.
  static final TtsPlayerService shared = TtsPlayerService();

  static const String language = 'en-US';
  static const double speechRate = 0.48;
  static const int maxChunkLength = 220;

  final FlutterTts _tts;
  final ValueNotifier<TtsPlaybackState> state =
      ValueNotifier<TtsPlaybackState>(TtsPlaybackState.stopped);
  final ValueNotifier<String?> activeDocumentKey = ValueNotifier<String?>(null);

  List<String> _chunks = const <String>[];
  int _chunkIndex = 0;
  int _session = 0;

  /// Splits [text] into sentence-sized chunks suitable for speech playback.
  static List<String> splitTextForSpeech(String text) {
    final normalized = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (normalized.isEmpty) return const <String>[];

    final sentences = normalized.split(RegExp(r'(?<=[.!?])\s+'));
    final chunks = <String>[];
    for (final sentence in sentences) {
      final trimmed = sentence.trim();
      if (trimmed.isEmpty) continue;
      if (trimmed.length <= maxChunkLength) {
        chunks.add(trimmed);
        continue;
      }

      // Break unusually long sentences on word boundaries.
      final buffer = StringBuffer();
      for (final word in trimmed.split(' ')) {
        if (buffer.isNotEmpty &&
            buffer.length + word.length + 1 > maxChunkLength) {
          chunks.add(buffer.toString());
          buffer.clear();
        }
        if (buffer.isNotEmpty) buffer.write(' ');
        buffer.write(word);
      }
      if (buffer.isNotEmpty) chunks.add(buffer.toString());
    }
    return chunks;
  }

  /// Starts reading [text] from the beginning, stopping any current playback.
  Future<void> play(String text, {String? documentKey}) async {
    final chunks = splitTextForSpeech(text);
    if (chunks.isEmpty) return;

    await stop();
    _chunks = chunks;
    _chunkIndex = 0;
    final session = ++_session;
    activeDocumentKey.value = documentKey;
    state.value = TtsPlaybackState.playing;

    await _configureVoice();
    await _speakCurrentChunk(session);
  }

  /// Pauses the current utterance so [resume] can continue from it.
  Future<void> pause() async {
    if (state.value != TtsPlaybackState.playing) return;
    await _tts.pause();
    state.value = TtsPlaybackState.paused;
  }

  /// Resumes from the paused utterance (or the current chunk as a fallback).
  Future<void> resume() async {
    if (state.value != TtsPlaybackState.paused) return;
    final session = _session;
    state.value = TtsPlaybackState.playing;
    await _speakCurrentChunk(session);
  }

  /// Stops playback and clears the active document.
  Future<void> stop() async {
    ++_session; // Ignore completion callbacks from the cancelled utterance.
    await _tts.stop();
    _chunks = const <String>[];
    _chunkIndex = 0;
    activeDocumentKey.value = null;
    state.value = TtsPlaybackState.stopped;
  }

  Future<void> dispose() async {
    await stop();
    state.dispose();
    activeDocumentKey.dispose();
  }

  Future<void> _configureVoice() async {
    try {
      await _tts.setLanguage(language);
      await _tts.setSpeechRate(speechRate);
    } catch (_) {
      // Continue with the platform's default voice if configuration fails.
    }
  }

  Future<void> _speakCurrentChunk(int session) async {
    if (session != _session || state.value != TtsPlaybackState.playing) return;
    if (_chunkIndex >= _chunks.length) {
      _finish(session);
      return;
    }
    try {
      await _tts.speak(_chunks[_chunkIndex]);
    } catch (_) {
      if (session == _session) _finish(session);
    }
  }

  void _handleChunkComplete() {
    if (state.value != TtsPlaybackState.playing) return;
    _chunkIndex++;
    if (_chunkIndex >= _chunks.length) {
      _finish(_session);
    } else {
      _speakCurrentChunk(_session);
    }
  }

  void _handleCancelled() {
    if (state.value == TtsPlaybackState.paused) return;
    _finish(_session);
  }

  void _finish(int session) {
    if (session != _session) return;
    ++_session;
    _chunks = const <String>[];
    _chunkIndex = 0;
    activeDocumentKey.value = null;
    state.value = TtsPlaybackState.stopped;
  }
}
