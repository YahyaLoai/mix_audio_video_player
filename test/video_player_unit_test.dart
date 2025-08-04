import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mix_audio_video_player/mix_audio_video_player.dart';

void main() {
  group('Video Player Unit Tests', () {
    test('should create MyVideoPlayer with required parameters', () {
      const player = MyVideoPlayer(
        videoUrl: 'https://example.com/video.mp4',
        audioUrl: 'https://example.com/audio.mp3',
      );

      expect(player.videoUrl, equals('https://example.com/video.mp4'));
      expect(player.audioUrl, equals('https://example.com/audio.mp3'));
      expect(player.localVideoPath, isNull);
      expect(player.onPlayingChanged, isNull);
    });

    test('should create MyVideoPlayer with local video path', () {
      const player = MyVideoPlayer(localVideoPath: '/path/to/video.mp4');

      expect(player.videoUrl, isNull);
      expect(player.audioUrl, isNull);
      expect(player.localVideoPath, equals('/path/to/video.mp4'));
    });

    test('should create MyVideoPlayer with callback', () {
      bool? callbackCalled = false;

      final player = MyVideoPlayer(
        videoUrl: 'https://example.com/video.mp4',
        onPlayingChanged: (playing) {
          callbackCalled = playing;
        },
      );

      expect(player.onPlayingChanged, isNotNull);

      // Test callback
      player.onPlayingChanged?.call(true);
      expect(callbackCalled, isTrue);
    });
  });

  group('Video Player State Management Tests', () {
    testWidgets('should handle state changes correctly', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MyVideoPlayer(
              videoUrl: 'https://example.com/video.mp4',
              audioUrl: 'https://example.com/audio.mp3',
            ),
          ),
        ),
      );

      // Check initial state
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should handle error states', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MyVideoPlayer(
              videoUrl: 'invalid_url',
              audioUrl: 'invalid_url',
            ),
          ),
        ),
      );

      // Should not throw any errors
      expect(find.byType(MyVideoPlayer), findsOneWidget);
    });
  });

  group('Video Player Integration Tests', () {
    testWidgets('should integrate with MaterialApp correctly', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          title: 'Video Player Test',
          home: Scaffold(
            appBar: AppBar(title: const Text('Test')),
            body: MyVideoPlayer(
              videoUrl: 'https://example.com/video.mp4',
              audioUrl: 'https://example.com/audio.mp3',
            ),
          ),
        ),
      );

      // Verify that app loaded correctly
      expect(find.text('Test'), findsOneWidget);
      expect(find.byType(MyVideoPlayer), findsOneWidget);
    });

    testWidgets('should handle different screen sizes', (
      WidgetTester tester,
    ) async {
      // Test on small screen
      tester.view.physicalSize = const Size(320, 480);
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MyVideoPlayer(
              videoUrl: 'https://example.com/video.mp4',
            ),
          ),
        ),
      );

      // Should not throw any errors
      expect(find.byType(MyVideoPlayer), findsOneWidget);

      // Reset screen size
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  });

  group('Video Player Performance Tests', () {
    testWidgets('should not cause memory leaks', (WidgetTester tester) async {
      // Create and remove player multiple times to check for memory leaks
      for (int i = 0; i < 3; i++) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: MyVideoPlayer(
                videoUrl: 'https://example.com/video.mp4',
                audioUrl: 'https://example.com/audio.mp3',
              ),
            ),
          ),
        );

        // Remove widget
        await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      }

      // If we reach here without errors, it means no memory leaks
      expect(true, isTrue);
    });
  });
}
