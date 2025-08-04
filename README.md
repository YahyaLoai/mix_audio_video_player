# Mix Audio Video Player

Advanced video and audio player for Flutter that supports synchronization between video and audio.

## Features

- ✅ Video and audio playback with automatic synchronization
- ✅ Support for local files and external links
- ✅ Playback speed control
- ✅ State management using regular `setState`
- ✅ Advanced error handling
- ✅ English user interface

## Installation

Add dependencies to your `pubspec.yaml` file:

```yaml
dependencies:
  flutter:
    sdk: flutter
  audio_session: ^0.2.2
  media_kit: ^1.2.0
  media_kit_video: ^1.2.0
```

Then run:

```bash
flutter pub get
```

## Usage

### Basic Usage

```dart
import 'package:mix_audio_video_player/mix_audio_video_player.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: MyVideoPlayer(
          videoUrl: 'https://example.com/video.mp4',
          audioUrl: 'https://example.com/audio.mp3',
          onPlayingChanged: (playing) {
            print('Video is playing: $playing');
          },
        ),
      ),
    );
  }
}
```

### Playing Local File

```dart
MyVideoPlayer(
  localVideoPath: '/path/to/local/video.mp4',
  onPlayingChanged: (playing) {
    // Handle playing state changes
  },
)
```

### Playing Video Without Separate Audio

```dart
MyVideoPlayer(
  videoUrl: 'https://example.com/video.mp4',
  // Built-in audio will be played
)
```

## Parameters

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `videoUrl` | `String?` | No | Video URL |
| `audioUrl` | `String?` | No | Separate audio URL |
| `localVideoPath` | `String?` | No | Local file path |
| `onPlayingChanged` | `ValueChanged<bool>?` | No | Playing state callback |

## Testing

The project includes comprehensive tests:

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test
flutter test test/mix_audio_video_player_test.dart
```

### Test Types

1. **Widget Tests**
   - Player loading tests
   - Error handling tests
   - State change tests

2. **Unit Tests**
   - Player creation tests
   - Parameter tests
   - Callback tests

3. **Integration Tests**
   - MaterialApp integration tests
   - Different screen sizes tests

4. **Performance Tests**
   - Memory leak tests
   - Performance tests

## Test Examples

### Player Loading Test

```dart
testWidgets('should show loading indicator initially', (WidgetTester tester) async {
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

  expect(find.byType(CircularProgressIndicator), findsOneWidget);
});
```

### Error Handling Test

```dart
testWidgets('should show error message when video cannot be loaded', (WidgetTester tester) async {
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

  await tester.pumpAndSettle();
  expect(find.text('Cannot play video'), findsOneWidget);
});
```

## Contributing

1. Fork the project
2. Create a new branch for your feature
3. Make your changes
4. Add tests for new features
5. Commit and push
6. Create a Pull Request

## License

This project is licensed under the MIT License. See the `LICENSE` file for details.

## Support

If you encounter any issues or have suggestions, please open an issue on GitHub.
