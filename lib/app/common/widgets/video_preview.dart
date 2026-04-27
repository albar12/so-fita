import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '/path.dart';

class VideoPreview extends StatefulWidget {
  final String videoPath;
  final bool readOnly;
  final VoidCallback? onRemove;

  const VideoPreview({super.key, required this.videoPath, required this.readOnly, this.onRemove});

  @override
  State<VideoPreview> createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<VideoPreview> {
  late VideoPlayerController _controller;
  bool isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(File(widget.videoPath))
      ..initialize().then((_) {
        setState(() {
          isInitialized = true;
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _controller.value.isPlaying ? _controller.pause() : _controller.play();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!isInitialized) {
      return const SizedBox(
        width: 90,
        height: 90,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            width: 90,
            height: 90,
            child: AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
            ),
          ),
        ),

        // tombol play
        Positioned.fill(
          child: GestureDetector(
            onTap: _togglePlay,
            child: Container(
              color: ColorConstant.black,
              child: Icon(
                _controller.value.isPlaying ? Icons.pause_circle : Icons.play_circle,
                size: 40,
                color: ColorConstant.shadesWhite,
              ),
            ),
          ),
        ),

        // tombol hapus
        if (!widget.readOnly)
          Positioned(
            top: 4,
            right: 4,
            child: GestureDetector(
              onTap: widget.onRemove,
              child: Container(
                decoration: BoxDecoration(color: ColorConstant.black, shape: BoxShape.circle),
                child: Icon(Icons.close, size: 20, color: ColorConstant.white),
              ),
            ),
          ),
      ],
    );
  }
}
