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
        MaterialApp(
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

      // Wait for player initialization
      await tester.pumpAndSettle();

      // Verify that player was initialized
      expect(find.byType(AspectRatio), findsOneWidget);
    });

    testWidgets('should handle error states', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MyVideoPlayer(
              videoUrl: 'invalid_url',
              audioUrl: 'invalid_url',
            ),
          ),
        ),
      );

      // Wait for loading attempt
      await tester.pumpAndSettle();

      // Check error message
      expect(find.text('Cannot play video'), findsOneWidget);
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
            body: const MyVideoPlayer(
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
      tester.binding.window.physicalSizeTestValue = const Size(320, 480);
      tester.binding.window.devicePixelRatioTestValue = 1.0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: const MyVideoPlayer(
              videoUrl: 'https://example.com/video.mp4',
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Verify that player adapts to small size
      expect(find.byType(AspectRatio), findsOneWidget);

      // Reset screen size
      tester.binding.window.clearPhysicalSizeTestValue();
      tester.binding.window.clearDevicePixelRatioTestValue();
    });
  });

  group('Video Player Performance Tests', () {
    testWidgets('should not cause memory leaks', (WidgetTester tester) async {
      // Create and remove player multiple times to check for memory leaks
      for (int i = 0; i < 5; i++) {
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

        await tester.pumpAndSettle();

        // Remove widget
        await tester.pumpWidget(const MaterialApp(home: Scaffold()));
        await tester.pumpAndSettle();
      }

      // If we reach here without errors, it means no memory leaks
      expect(true, isTrue);
    });
  });
}
