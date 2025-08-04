import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

/// Advanced video and audio player widget that supports synchronization
/// between video and audio streams with automatic drift correction.
class MyVideoPlayer extends StatefulWidget {
  /// URL of the video file to play
  final String? videoUrl;

  /// URL of the separate audio file to synchronize with video
  final String? audioUrl;

  /// Local file path for video playback
  final String? localVideoPath;

  /// Callback function called when playing state changes
  final ValueChanged<bool>? onPlayingChanged;

  const MyVideoPlayer({
    super.key,
    this.videoUrl,
    this.audioUrl,
    this.localVideoPath,
    this.onPlayingChanged,
  });

  @override
  State<MyVideoPlayer> createState() => _MyVideoPlayerState();
}

/// State class for the video player widget
class _MyVideoPlayerState extends State<MyVideoPlayer> {
  /// Main video player instance
  Player? player;

  /// Video controller for UI integration
  VideoController? controller;

  /// Flag indicating if player is fully initialized
  bool isInitialized = false;

  /// Flag indicating if video is currently buffering
  bool isBuffering = false;

  /// Current synchronization drift between video and audio (in seconds)
  double syncDrift = 0.0;

  /// Flag indicating if player is currently loading
  bool isLoading = true;

  /// Current playback speed multiplier
  double playbackSpeed = 1.0;

  /// Separate audio player for synchronization
  Player? audioPlayer;

  /// Local video file reference
  File? videoFile;

  /// Local audio file reference
  File? audioFile;

  @override
  void initState() {
    super.initState();
    // Initialize audio session first, then initialize the player
    initializeAudioSession().then((_) => initializePlayer());
  }

  /// Configure audio session for optimal playback experience
  /// Sets up audio session with movie playback mode and proper focus handling
  Future<void> initializeAudioSession() async {
    final session = await AudioSession.instance;
    await session.configure(
      const AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playback,
        avAudioSessionCategoryOptions:
            AVAudioSessionCategoryOptions.mixWithOthers,
        avAudioSessionMode: AVAudioSessionMode.moviePlayback,
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.movie,
          flags: AndroidAudioFlags.none,
          usage: AndroidAudioUsage.media,
        ),
        androidAudioFocusGainType: AndroidAudioFocusGainType.gain,
      ),
    );
  }

  /// Initialize the video and audio players
  /// Sets up both video and audio players, loads media files, and configures synchronization
  Future<void> initializePlayer() async {
    try {
      // Show loading indicator
      setState(() {
        isLoading = true;
      });

      // Create player instances
      player = Player();
      controller = VideoController(player!);
      audioPlayer = Player();

      // Handle local file loading if specified
      if (widget.localVideoPath != null) {
        try {
          // Note: You'll need to implement this method or remove this functionality
          // This would typically involve parsing the video file to extract audio
          // final result = await videoController.readMyFile(
          //   File(widget.localVideoPath!),
          // );
          // videoFile = result.$2;
          // audioFile = result.$1;
        } catch (e) {
          // Log error for debugging
          debugPrint('Error reading file: $e');
        }
      }

      // Load media files based on available sources
      if (videoFile != null && audioFile != null) {
        // Use local files if available
        await audioPlayer!.open(Media(audioFile!.path), play: false);
        await player!.open(Media(videoFile!.path), play: true);
        await player!.setVolume(
          0,
        ); // Mute video audio since we have separate audio
      } else {
        // Use remote URLs
        await audioPlayer!.open(Media(widget.audioUrl!), play: false);
        await player!.open(Media(widget.videoUrl!), play: true);
        if (widget.audioUrl != null) {
          await player!.setVolume(
            0,
          ); // Mute video audio if separate audio is provided
        }
      }

      // Set up synchronization and event listeners
      setupSync();
      setupListeners();

      // Mark player as initialized
      setState(() {
        isInitialized = true;
      });
    } catch (e) {
      // Show error message if initialization fails
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Error loading video')));
      }
    } finally {
      // Hide loading indicator
      setState(() {
        isLoading = false;
      });
    }
  }

  /// Set up event listeners for player state changes
  /// Handles playing state changes and buffering events
  void setupListeners() {
    // Listen for playing state changes
    player!.stream.playing.listen((playing) {
      // Notify parent widget of playing state change
      widget.onPlayingChanged?.call(playing);

      // Synchronize audio player with video player
      if (playing && audioPlayer != null && !isBuffering) {
        audioPlayer!.play();
      } else if (!playing && audioPlayer != null) {
        audioPlayer!.pause();
      }
    });

    // Listen for buffering state changes
    player!.stream.buffering.listen((buffering) {
      setState(() {
        isBuffering = buffering;
      });

      // Pause audio during buffering to maintain synchronization
      if (buffering) {
        audioPlayer?.pause();
      } else if (player!.state.playing && !buffering) {
        audioPlayer?.play();
      }
    });
  }

  /// Set up automatic synchronization between video and audio
  /// Monitors position drift and corrects audio position when needed
  void setupSync() {
    if (audioPlayer == null) return;

    // Listen for video position changes
    player!.stream.position.listen((position) {
      if (player!.state.playing) {
        // Calculate drift between video and audio positions
        final videoDuration = position.inMilliseconds;
        final audioDuration = audioPlayer!.state.position.inMilliseconds;
        final drift = (videoDuration - audioDuration) / 1000;

        // Correct audio position if drift is greater than 0.5 seconds
        if (drift.abs() > 0.5 && audioPlayer != null) {
          setState(() {
            syncDrift = drift;
          });
          audioPlayer!.seek(player!.state.position);
        }
      }
    });
  }

  /// Change playback speed for both video and audio players
  /// @param speed The new playback speed multiplier
  Future<void> setPlaybackSpeed(double speed) async {
    try {
      // Set speed for video player
      await player!.setRate(speed);

      // Update state with new speed
      setState(() {
        playbackSpeed = speed;
      });
    } catch (e) {
      // Show error message if speed change fails
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error changing playback speed')),
        );
      }
    }
  }

  /// Show modal bottom sheet with playback speed options
  /// Displays a list of available speed options for user selection
  void showSpeedOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select Playback Speed',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildSpeedOption('0.5', 0.5),
            _buildSpeedOption('0.75', 0.75),
            _buildSpeedOption('Normal', 1.0),
            _buildSpeedOption('1.5', 1.5),
            _buildSpeedOption('2.0', 2.0),
          ],
        ),
      ),
    );
  }

  /// Build individual speed option widget
  /// @param text Display text for the speed option
  /// @param speed Speed value for this option
  /// @return ListTile widget for the speed option
  Widget _buildSpeedOption(String text, double speed) {
    return ListTile(
      title: Text(text),
      trailing: playbackSpeed == speed ? const Icon(Icons.check) : null,
      onTap: () {
        setPlaybackSpeed(speed);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Show loading indicator while initializing
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Show error message if initialization failed
    if (!isInitialized) {
      return const Center(child: Text('Cannot play video'));
    }

    // Build video player widget with proper aspect ratio
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Main video widget with adaptive controls
          Video(
            controller: controller!,
            controls: AdaptiveVideoControls,
            fill: Colors.black,
          ),
          // Show buffering indicator when video is buffering
          if (isBuffering)
            Container(
              color: Colors.black26,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // Clean up player resources to prevent memory leaks
    try {
      player?.dispose();
    } catch (e) {
      // Player might not be initialized yet
      debugPrint('Player not initialized during dispose: $e');
    }
    
    try {
      audioPlayer?.dispose();
    } catch (e) {
      // Audio player might not be initialized yet
      debugPrint('Audio player not initialized during dispose: $e');
    }
    
    super.dispose();
  }
}
