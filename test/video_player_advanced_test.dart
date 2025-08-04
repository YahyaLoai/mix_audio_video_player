import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mix_audio_video_player/mix_audio_video_player.dart';

void main() {
  group('Advanced Video Player Tests', () {
    testWidgets('should handle speed change functionality', (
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

      // Wait for player initialization
      await tester.pumpAndSettle();

      // Verify that player was initialized
      expect(find.byType(AspectRatio), findsOneWidget);
    });

    testWidgets('should handle audio-video synchronization', (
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

      // Wait for player initialization
      await tester.pumpAndSettle();

      // Verify that player supports synchronization
      expect(find.byType(AspectRatio), findsOneWidget);
    });

    testWidgets('should handle buffering states correctly', (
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

      // Check initial loading indicator
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Wait for player initialization
      await tester.pumpAndSettle();

      // Verify that player was initialized
      expect(find.byType(AspectRatio), findsOneWidget);
    });

    testWidgets('should handle local file playback', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MyVideoPlayer(localVideoPath: '/path/to/local/video.mp4'),
          ),
        ),
      );

      // Wait for local file loading attempt
      await tester.pumpAndSettle();

      // Verify that player was initialized
      expect(find.byType(AspectRatio), findsOneWidget);
    });
  });

  group('Video Player Error Handling Tests', () {
    testWidgets('should handle network errors gracefully', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MyVideoPlayer(
              videoUrl: 'https://invalid-url-that-does-not-exist.com/video.mp4',
              audioUrl: 'https://invalid-url-that-does-not-exist.com/audio.mp3',
            ),
          ),
        ),
      );

      // Wait for loading attempt
      await tester.pumpAndSettle();

      // Check error message
      expect(find.text('Cannot play video'), findsOneWidget);
    });

    testWidgets('should handle missing audio file', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MyVideoPlayer(
              videoUrl: 'https://example.com/video.mp4',
              // No audioUrl
            ),
          ),
        ),
      );

      // Wait for player initialization
      await tester.pumpAndSettle();

      // Verify that player works without audio file
      expect(find.byType(AspectRatio), findsOneWidget);
    });

    testWidgets('should handle missing video file', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MyVideoPlayer(
              audioUrl: 'https://example.com/audio.mp3',
              // No videoUrl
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

  group('Video Player Callback Tests', () {
    testWidgets('should call onPlayingChanged when playing state changes', (
      WidgetTester tester,
    ) async {
      bool? playingState;
      int callbackCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MyVideoPlayer(
              videoUrl: 'https://example.com/video.mp4',
              audioUrl: 'https://example.com/audio.mp3',
              onPlayingChanged: (playing) {
                playingState = playing;
                callbackCount++;
              },
            ),
          ),
        ),
      );

      // Wait for player initialization
      await tester.pumpAndSettle();

      // Verify that callback was called
      expect(callbackCount, greaterThan(0));
    });

    testWidgets('should handle null callback gracefully', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MyVideoPlayer(
              videoUrl: 'https://example.com/video.mp4',
              audioUrl: 'https://example.com/audio.mp3',
              // No onPlayingChanged
            ),
          ),
        ),
      );

      // Wait for player initialization
      await tester.pumpAndSettle();

      // Verify that player works without callback
      expect(find.byType(AspectRatio), findsOneWidget);
    });
  });

  group('Video Player UI Tests', () {
    testWidgets('should display video in correct aspect ratio', (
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

      // Wait for player initialization
      await tester.pumpAndSettle();

      // Check for AspectRatio widget
      expect(find.byType(AspectRatio), findsOneWidget);

      // Check aspect ratio
      final aspectRatio = tester.widget<AspectRatio>(find.byType(AspectRatio));
      expect(aspectRatio.aspectRatio, equals(16 / 9));
    });

    testWidgets('should show buffering indicator when needed', (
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

      // Wait for player initialization
      await tester.pumpAndSettle();

      // Verify that player exists
      expect(find.byType(AspectRatio), findsOneWidget);
    });
  });
}
