import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '/path.dart';

class FullScreenVideoPlayer extends StatefulWidget {
  final String videoPath;

  const FullScreenVideoPlayer({super.key, required this.videoPath});

  @override
  State<FullScreenVideoPlayer> createState() => _FullScreenVideoPlayerState();
}

class _FullScreenVideoPlayerState extends State<FullScreenVideoPlayer> {
  late VideoPlayerController _controller;
  bool _showControls = true;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.file(File(widget.videoPath))
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });

    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  void _togglePlayPause() {
    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = _controller.value.duration;
    final position = _controller.value.position;

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: () {
          setState(() {
            _showControls = !_showControls;
          });
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            // VIDEO
            Center(
              child:
                  _controller.value.isInitialized
                      ? AspectRatio(
                        aspectRatio: _controller.value.aspectRatio,
                        child: VideoPlayer(_controller),
                      )
                      : const CircularProgressIndicator(),
            ),

            // PLAY/PAUSE BUTTON
            AnimatedOpacity(
              opacity: (_showControls && !_controller.value.isPlaying) ? 1 : 0,
              duration: Duration(milliseconds: 300),
              child: IconButton(
                iconSize: 80,
                color: ColorConstant.shadesWhite,
                icon: Icon(_controller.value.isPlaying ? Icons.pause_circle : Icons.play_circle),
                onPressed: _togglePlayPause,
              ),
            ),

            // BOTTOM CONTROLS
            if (_showControls)
              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
                child: Column(
                  children: [
                    VideoProgressIndicator(
                      _controller,
                      allowScrubbing: true,
                      colors: VideoProgressColors(
                        playedColor: Colors.red,
                        bufferedColor: Colors.white54,
                        backgroundColor: Colors.white24,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _formatDuration(position),
                          style: FontFamilyConstant.primaryFont.copyWith(
                            color: ColorConstant.shadesWhite,
                            fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                          ),
                        ),
                        Text(
                          _formatDuration(total),
                          style: FontFamilyConstant.primaryFont.copyWith(
                            color: ColorConstant.shadesWhite,
                            fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            // CLOSE BUTTON
            Positioned(
              top: 40,
              right: 20,
              child: AnimatedOpacity(
                opacity: (_showControls && !_controller.value.isPlaying) ? 1 : 0,
                duration: const Duration(milliseconds: 300),
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
