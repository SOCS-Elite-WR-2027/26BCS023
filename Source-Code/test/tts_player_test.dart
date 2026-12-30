import 'package:docusimplify/screens/results_view.dart';
import 'package:docusimplify/services/document_processing_service.dart';
import 'package:docusimplify/services/processed_documents_store.dart';
import 'package:docusimplify/services/tts_player_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeFlutterTts extends FlutterTts {
  final List<String> spoken = <String>[];
  int pauseCalls = 0;
  int stopCalls = 0;
  String? language;
  double? speechRate;

  @override
  Future<dynamic> setLanguage(String language) async {
    this.language = language;
    return 1;
  }

  @override
  Future<dynamic> setSpeechRate(double rate) async {
    speechRate = rate;
    return 1;
  }

  @override
  Future<dynamic> speak(String text, {bool focus = false}) async {
    spoken.add(text);
    return 1;
  }

  @override
  Future<dynamic> pause() async {
    pauseCalls++;
    return 1;
  }

  @override
  Future<dynamic> stop() async {
    stopCalls++;
    return 1;
  }

  void completeUtterance() => completionHandler?.call();

  void cancelUtterance() => cancelHandler?.call();

  void failUtterance() => errorHandler?.call('error');
}

ProcessedDocumentResult _sampleResult({String fileName = 'notice.pdf'}) {
  return ProcessedDocumentResult.success(
    fileName: fileName,
    createdAt: DateTime(2026, 12, 30),
    category: 'Legal',
    confidence: 0.9,
    extractedText: 'Original text',
    summary: 'You must submit the form by Friday.',
    importantInfo: ['The office closes at 5 PM.'],
    deadlines: ['Due Friday.'],
    requiredActions: ['Sign the form.'],
  );
}

void main() {
  setUp(() => ProcessedDocumentsStore.results.value = <ProcessedDocumentResult>[]);
  tearDown(() => ProcessedDocumentsStore.results.value = <ProcessedDocumentResult>[]);

  test('splits text into sentence chunks and wraps long sentences', () {
    final chunks = TtsPlayerService.splitTextForSpeech(
      'First sentence. Second sentence. ${List.generate(60, (i) => 'word$i').join(' ')}',
    );
    expect(chunks.length, greaterThan(3));
    expect(chunks.first, 'First sentence.');
    expect(chunks[1], 'Second sentence.');
    expect(chunks.every((c) => c.length <= TtsPlayerService.maxChunkLength), isTrue);
    expect(TtsPlayerService.splitTextForSpeech('   '), isEmpty);
  });

  test('play speaks the first chunk and advances through completion events', () async {
    final fake = FakeFlutterTts();
    final player = TtsPlayerService(tts: fake);
    addTearDown(player.dispose);

    await player.play('First sentence. Second sentence.', documentKey: 'doc-1');

    expect(player.state.value, TtsPlaybackState.playing);
    expect(player.activeDocumentKey.value, 'doc-1');
    expect(fake.language, TtsPlayerService.language);
    expect(fake.speechRate, TtsPlayerService.speechRate);
    expect(fake.spoken, ['First sentence.']);

    fake.completeUtterance();
    await Future<void>.delayed(Duration.zero);
    expect(fake.spoken, ['First sentence.', 'Second sentence.']);

    fake.completeUtterance();
    expect(player.state.value, TtsPlaybackState.stopped);
    expect(player.activeDocumentKey.value, isNull);
  });

  test('pause and resume continue from the current chunk', () async {
    final fake = FakeFlutterTts();
    final player = TtsPlayerService(tts: fake);
    addTearDown(player.dispose);

    await player.play('One. Two. Three.', documentKey: 'doc-1');
    fake.completeUtterance(); // Advance to "Two."
    await Future<void>.delayed(Duration.zero);
    expect(fake.spoken, ['One.', 'Two.']);

    await player.pause();
    expect(fake.pauseCalls, 1);
    expect(player.state.value, TtsPlaybackState.paused);
    expect(player.activeDocumentKey.value, 'doc-1');

    // A late completion callback while paused must not advance playback.
    fake.completeUtterance();
    await Future<void>.delayed(Duration.zero);
    expect(fake.spoken, ['One.', 'Two.']);

    await player.resume();
    expect(player.state.value, TtsPlaybackState.playing);
    expect(fake.spoken, ['One.', 'Two.', 'Two.']);

    fake.completeUtterance();
    await Future<void>.delayed(Duration.zero);
    expect(fake.spoken.last, 'Three.');
  });

  test('stop cancels playback and ignores late completion callbacks', () async {
    final fake = FakeFlutterTts();
    final player = TtsPlayerService(tts: fake);
    addTearDown(player.dispose);

    await player.play('One. Two.', documentKey: 'doc-1');
    await player.stop();

    expect(fake.stopCalls, greaterThanOrEqualTo(1));
    expect(player.state.value, TtsPlaybackState.stopped);
    expect(player.activeDocumentKey.value, isNull);
    expect(fake.spoken, ['One.']);

    fake.completeUtterance();
    expect(fake.spoken, ['One.']);
    expect(player.state.value, TtsPlaybackState.stopped);
  });

  test('playback resets to stopped on a TTS error', () async {
    final fake = FakeFlutterTts();
    final player = TtsPlayerService(tts: fake);
    addTearDown(player.dispose);

    await player.play('One. Two.');
    fake.failUtterance();
    expect(player.state.value, TtsPlaybackState.stopped);
    expect(player.activeDocumentKey.value, isNull);
  });

  testWidgets('results screen exposes Play, Pause, Resume and Stop', (tester) async {
    final fake = FakeFlutterTts();
    final player = TtsPlayerService(tts: fake);
    ProcessedDocumentsStore.results.value = [_sampleResult()];

    await tester.pumpWidget(MaterialApp(home: ResultsView(player: player)));
    await tester.pumpAndSettle();

    expect(find.text('Listen to simplified document'), findsOneWidget);
    expect(find.byTooltip('Play'), findsOneWidget);
    expect(find.byTooltip('Pause'), findsNothing);
    expect(find.byTooltip('Stop'), findsNothing);

    await tester.tap(find.byTooltip('Play'));
    await tester.pumpAndSettle();
    expect(find.text('Playing simplified document...'), findsOneWidget);
    expect(find.byTooltip('Pause'), findsOneWidget);
    expect(find.byTooltip('Stop'), findsOneWidget);
    expect(fake.spoken.first, contains('You must submit the form by Friday.'));

    await tester.tap(find.byTooltip('Pause'));
    await tester.pumpAndSettle();
    expect(find.text('Paused'), findsOneWidget);
    expect(find.byTooltip('Resume'), findsOneWidget);
    expect(find.byTooltip('Stop'), findsOneWidget);

    await tester.tap(find.byTooltip('Resume'));
    await tester.pumpAndSettle();
    expect(find.text('Playing simplified document...'), findsOneWidget);
    expect(find.byTooltip('Pause'), findsOneWidget);

    await tester.tap(find.byTooltip('Stop'));
    await tester.pumpAndSettle();
    expect(find.text('Listen to simplified document'), findsOneWidget);
    expect(find.byTooltip('Play'), findsOneWidget);
    expect(find.byTooltip('Stop'), findsNothing);

    // Playback walks through the full simplified document, not just the summary.
    await tester.tap(find.byTooltip('Play'));
    await tester.pumpAndSettle();
    for (var i = 0; i < 6; i++) {
      if (player.state.value == TtsPlaybackState.stopped) break;
      fake.completeUtterance();
      await tester.pumpAndSettle();
    }
    final spoken = fake.spoken.join(' ');
    expect(spoken, contains('You must submit the form by Friday.'));
    expect(spoken, contains('Important information:'));
    expect(spoken, contains('Deadlines:'));
    expect(spoken, contains('Required actions:'));
    expect(player.state.value, TtsPlaybackState.stopped);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('only the active result card shows playback controls', (tester) async {
    final fake = FakeFlutterTts();
    final player = TtsPlayerService(tts: fake);
    ProcessedDocumentsStore.results.value = [
      _sampleResult(fileName: 'first.pdf'),
      _sampleResult(fileName: 'second.pdf'),
    ];

    await tester.pumpWidget(MaterialApp(home: ResultsView(player: player)));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Play'), findsNWidgets(2));

    await tester.tap(find.byTooltip('Play').first);
    await tester.pumpAndSettle();

    expect(find.byTooltip('Play'), findsOneWidget);
    expect(find.byTooltip('Pause'), findsOneWidget);
    expect(find.byTooltip('Stop'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
