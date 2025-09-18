
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String videoUrl;

  const VideoPlayerScreen({super.key, required this.videoUrl});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;
  bool _showControls = true;
  Timer? _hideControlsTimer;

  @override
  void initState() {
    super.initState();
    // ignore: deprecated_member_use
    _controller = VideoPlayerController.network(widget.videoUrl);
    _initializeVideoPlayerFuture = _controller.initialize().then((_) {
      // Ensure the first frame is shown after the video is initialized.
      if (mounted) {
        setState(() {});
        _controller.play(); // Start playing the video only after it's initialized.
        _startHideControlsTimer();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _hideControlsTimer?.cancel();
    super.dispose();
  }

  void _startHideControlsTimer() {
    _hideControlsTimer?.cancel();
    _hideControlsTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _controller.value.isPlaying) {
        setState(() {
          _showControls = false;
        });
      }
    });
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
    if (_showControls) {
      _startHideControlsTimer();
    }
  }

  void _onPlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        _hideControlsTimer?.cancel();
      } else {
        _controller.play();
        _startHideControlsTimer();
      }
    });
  }

  void _onSeek(Duration seekDuration) {
    final newPosition = _controller.value.position + seekDuration;
    _controller.seekTo(newPosition);
    if (_showControls) {
      _startHideControlsTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _toggleControls,
        child: FutureBuilder(
          future: _initializeVideoPlayerFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done &&
                _controller.value.isInitialized) {
              return Stack(
                children: [
                  Center(
                    child: AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                  AnimatedOpacity(
                    opacity: _showControls ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 40,
                          left: 16,
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                            color: Colors.black.withOpacity(0.5),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ValueListenableBuilder(
                                  valueListenable: _controller,
                                  builder: (context, VideoPlayerValue value, child) {
                                    if (!value.isInitialized) {
                                      return Container();
                                    }
                                    double bufferedEnd = 0.0;
                                    if (value.buffered.isNotEmpty) {
                                      bufferedEnd = value.buffered.last.end.inMilliseconds.toDouble();
                                    }
                                    return Column(
                                      children: [
                                        SizedBox(
                                          height: 20,
                                          child: Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              // Slider for buffered progress (non-interactive)
                                              SliderTheme(
                                                data: SliderTheme.of(context).copyWith(
                                                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 0),
                                                  overlayShape: const RoundSliderOverlayShape(overlayRadius: 0),
                                                  trackHeight: 2,
                                                  padding: EdgeInsets.symmetric(horizontal: 22)
                                                ),
                                                child: Slider(
                                                  value: bufferedEnd.clamp(0.0, value.duration.inMilliseconds.toDouble()),
                                                  min: 0.0,
                                                  max: value.duration.inMilliseconds.toDouble(),
                                                  activeColor: Colors.grey,
                                                  inactiveColor: Colors.grey.withOpacity(0.3),
                                                  onChanged: (value) {},
                                                ),
                                              ),
                                              // Slider for playback progress (interactive)
                                              Slider(
                                                value: value.position.inMilliseconds
                                                    .toDouble()
                                                    .clamp(0.0, value.duration.inMilliseconds.toDouble()),
                                                min: 0.0,
                                                max: value.duration.inMilliseconds.toDouble(),
                                                activeColor: Colors.red,
                                                inactiveColor: Colors.transparent, // Makes the track transparent
                                                onChanged: (newValue) {
                                                  _controller.seekTo(Duration(milliseconds: newValue.toInt()));
                                                },
                                                onChangeStart: (_) {
                                                  _hideControlsTimer?.cancel();
                                                },
                                                onChangeEnd: (_) {
                                                  _startHideControlsTimer();
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              '${value.position.inMinutes.toString().padLeft(2, '0')}:${(value.position.inSeconds % 60).toString().padLeft(2, '0')}',
                                              style: const TextStyle(color: Colors.white),
                                            ),
                                            Text(
                                              '${value.duration.inMinutes.toString().padLeft(2, '0')}:${(value.duration.inSeconds % 60).toString().padLeft(2, '0')}',
                                              style: const TextStyle(color: Colors.white),
                                            ),
                                          ],
                                        )
                                      ],
                                    );
                                  },
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.replay_10, color: Colors.white, size: 30),
                                      onPressed: () => _onSeek(const Duration(seconds: -10)),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                                        color: Colors.white,
                                        size: 40,
                                      ),
                                      onPressed: _onPlayPause,
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.forward_10, color: Colors.white, size: 30),
                                      onPressed: () => _onSeek(const Duration(seconds: 10)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            } else {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
          },
        ),
      ),
    );
  }
}
