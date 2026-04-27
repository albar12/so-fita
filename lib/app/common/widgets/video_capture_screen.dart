import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '/path.dart';

class VideoCaptureScreen extends StatefulWidget {
  const VideoCaptureScreen({super.key, required this.duration});

  final int duration;

  @override
  State<VideoCaptureScreen> createState() => _VideoCaptureScreenState();
}

class _VideoCaptureScreenState extends State<VideoCaptureScreen> {
  CameraController? controller;
  List<CameraDescription>? cameras;
  int selectedCameraIndex = 0;
  FlashMode currentFlashMode = FlashMode.off;

  bool isRecording = false;

  Timer? recordingTimer;
  // static const int maxDuration = 5; // 5 detik

  int currentSeconds = 1;
  Timer? secondsTimer;

  @override
  void initState() {
    super.initState();
    _initCamera(selectedCameraIndex);
  }

  Future<void> _initCamera(int cameraIndex) async {
    cameras = await availableCameras();
    if (cameras == null || cameras!.isEmpty) return;

    controller?.dispose();

    controller = CameraController(
      cameras![cameraIndex],
      ResolutionPreset.high,
      enableAudio: true, // wajib true untuk video
    );

    try {
      await controller!.initialize();
      await controller!.setFlashMode(FlashMode.off);

      if (mounted) {
        setState(() {
          selectedCameraIndex = cameraIndex;
          currentFlashMode = FlashMode.off;
        });
      }
    } catch (e) {
      debugPrint("Camera init error: $e");
    }
  }

  @override
  void dispose() {
    secondsTimer?.cancel();
    controller?.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    if (!(controller?.value.isInitialized ?? false)) return;
    if (controller!.value.isRecordingVideo) return;

    try {
      await controller!.startVideoRecording();

      setState(() {
        isRecording = true;
        currentSeconds = 1;
      });

      /// Timer untuk UI counter
      secondsTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (currentSeconds < widget.duration) {
          setState(() {
            currentSeconds++;
          });
        }
      });

      /// Timer utama stop recording
      recordingTimer = Timer(Duration(seconds: (widget.duration + 1)), () {
        _stopRecording();
      });
    } catch (e) {
      debugPrint("Start recording error: $e");
    }
  }

  Future<void> _stopRecording() async {
    if (!controller!.value.isRecordingVideo) return;

    try {
      secondsTimer?.cancel();
      secondsTimer = null;

      XFile file = await controller!.stopVideoRecording();

      setState(() {
        isRecording = false;
      });

      Navigator.pop(context, file.path);
    } catch (e) {
      debugPrint("Stop recording error: $e");
    }
  }

  Future<void> _onTapToFocus(BuildContext context, TapUpDetails details) async {
    if (controller == null || !controller!.value.isInitialized) return;

    final box = context.findRenderObject() as RenderBox;
    final offset = box.globalToLocal(details.globalPosition);

    final normalizedX = offset.dx / box.size.width;
    final normalizedY = offset.dy / box.size.height;

    if (controller!.value.focusPointSupported) {
      await controller!.setFocusPoint(Offset(normalizedX, normalizedY));
      await controller!.setFocusMode(FocusMode.auto);
    }
  }

  void _switchCamera() {
    if (cameras == null || cameras!.length < 2) return;
    final newIndex = (selectedCameraIndex + 1) % cameras!.length;
    _initCamera(newIndex);
  }

  Future<void> _toggleFlash() async {
    if (controller == null || !controller!.value.isInitialized) return;

    FlashMode newMode = currentFlashMode == FlashMode.off ? FlashMode.torch : FlashMode.off;

    try {
      await controller!.setFlashMode(newMode);
      setState(() => currentFlashMode = newMode);
    } catch (e) {
      debugPrint("Flash error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    if (controller == null || !controller!.value.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: ColorConstant.black,
      body: Stack(
        children: [
          /// 1️⃣ Camera Full Screen
          Positioned.fill(
            child: GestureDetector(
              onTapUp: (details) => _onTapToFocus(context, details),
              child: CameraPreview(controller!),
            ),
          ),

          /// 2️⃣ Timer
          if (isRecording)
            Positioned(
              top: 60,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: ColorConstant.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "$currentSeconds s",
                    style: FontFamilyConstant.primaryFont.copyWith(
                      color: ColorConstant.shadesWhite,
                      fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          Positioned(
            top: 50,
            right: 20,
            child: FloatingActionButton(
              backgroundColor: ColorConstant.black.withOpacity(0.5),
              shape: CircleBorder(),
              heroTag: "flash",
              onPressed: _toggleFlash,
              child: Icon(
                currentFlashMode == FlashMode.torch ? Icons.flash_on : Icons.flash_off,
                color: ColorConstant.shadesWhite,
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  backgroundColor: ColorConstant.black.withOpacity(0.5),
                  shape: CircleBorder(),
                  heroTag: "close",
                  onPressed: () => Navigator.pop(context),
                  child: Icon(Icons.close, color: ColorConstant.shadesWhite),
                ),
                FloatingActionButton(
                  heroTag: "record",
                  backgroundColor: ColorConstant.shadesWhite,
                  shape: CircleBorder(),
                  onPressed: () {
                    if (isRecording) {
                      _stopRecording();
                    } else {
                      _startRecording();
                    }
                  },
                  child:
                      isRecording
                          ? Icon(Icons.stop)
                          : Icon(Icons.circle, color: ColorConstant.redOrange),
                ),
                FloatingActionButton(
                  backgroundColor: ColorConstant.black.withOpacity(0.5),
                  shape: CircleBorder(),
                  heroTag: "switch",
                  onPressed: _switchCamera,
                  child: Icon(Icons.cameraswitch, color: ColorConstant.shadesWhite),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
