import 'package:flutter/material.dart';
import 'package:mix_audio_video_player/mix_audio_video_player.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mix Audio Video Player Example',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const VideoPlayerExample(),
    );
  }
}

class VideoPlayerExample extends StatefulWidget {
  const VideoPlayerExample({super.key});

  @override
  State<VideoPlayerExample> createState() => _VideoPlayerExampleState();
}

class _VideoPlayerExampleState extends State<VideoPlayerExample> {
  bool isPlaying = false;
  String currentStatus = 'Ready';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Player Example'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // Playing status
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Status: $currentStatus',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(
                  isPlaying ? Icons.play_arrow : Icons.pause,
                  color: isPlaying ? Colors.green : Colors.red,
                  size: 24,
                ),
              ],
            ),
          ),

          // Video player
          Expanded(
            child: MyVideoPlayer(
              videoUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
              audioUrl:
                  'https://www.soundjay.com/misc/sounds/bell-ringing-05.wav',
              onPlayingChanged: (playing) {
                setState(() {
                  isPlaying = playing;
                  currentStatus = playing ? 'Playing' : 'Stopped';
                });
              },
            ),
          ),

          // Additional information
          Container(
            padding: const EdgeInsets.all(16),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Player Information:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  '• Supports video and audio playback with automatic synchronization',
                ),
                Text('• Supports changing playback speed'),
                Text('• Supports local files and external links'),
                Text('• Advanced error handling'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
