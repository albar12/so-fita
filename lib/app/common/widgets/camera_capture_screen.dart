import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '/path.dart';

class CameraCaptureScreen extends StatefulWidget {
  const CameraCaptureScreen({super.key});

  @override
  State<CameraCaptureScreen> createState() => _CameraCaptureScreenState();
}

class _CameraCaptureScreenState extends State<CameraCaptureScreen> {
  CameraController? controller;
  List<CameraDescription>? cameras;
  int selectedCameraIndex = 0; // kamera aktif
  FlashMode currentFlashMode = FlashMode.off; // default flash

  @override
  void initState() {
    super.initState();
    _initCamera(selectedCameraIndex);
  }

  Future<void> _initCamera(int cameraIndex) async {
    cameras = await availableCameras();
    if (cameras == null || cameras!.isEmpty) return;

    controller?.dispose();
    controller = CameraController(cameras![cameraIndex], ResolutionPreset.high, enableAudio: false);

    try {
      await controller!.initialize();
      // reset flash ke off tiap ganti kamera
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
    controller?.dispose();
    super.dispose();
  }

  Future<void> _captureImage() async {
    if (!(controller?.value.isInitialized ?? false)) return;
    final file = await controller!.takePicture();
    Navigator.pop(context, file.path);
  }

  Future<void> _onTapToFocus(BuildContext context, TapUpDetails details) async {
    if (controller == null || !controller!.value.isInitialized) return;

    try {
      final box = context.findRenderObject() as RenderBox;
      final offset = box.globalToLocal(details.globalPosition);

      final normalizedX = offset.dx / box.size.width;
      final normalizedY = offset.dy / box.size.height;

      if (controller!.value.focusPointSupported) {
        await controller!.setFocusPoint(Offset(normalizedX, normalizedY));
        await controller!.setFocusMode(FocusMode.auto);
      } else {
        await controller!.setFocusMode(FocusMode.auto);
      }
    } catch (e) {
      debugPrint("Focus error: $e");
    }
  }

  void _switchCamera() {
    if (cameras == null || cameras!.length < 2) return;
    final newIndex = (selectedCameraIndex + 1) % cameras!.length;
    _initCamera(newIndex);
  }

  Future<void> _toggleFlash() async {
    if (controller == null || !controller!.value.isInitialized) return;

    FlashMode newMode;
    if (currentFlashMode == FlashMode.off) {
      newMode = FlashMode.torch;
    } else {
      newMode = FlashMode.off;
    }

    try {
      await controller!.setFlashMode(newMode);
      setState(() {
        currentFlashMode = newMode;
      });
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
      body: Column(
        children: [
          Stack(
            children: [
              GestureDetector(
                onTapUp: (details) => _onTapToFocus(context, details),
                child: CameraPreview(controller!),
              ),

              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 16.0),
                  child: FloatingActionButton(
                    onPressed: _toggleFlash,
                    child: Icon(
                      currentFlashMode == FlashMode.torch ? Icons.flash_on : Icons.flash_off,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.close),
                  ),
                  FloatingActionButton(onPressed: _captureImage, child: const Icon(Icons.camera)),
                  FloatingActionButton(
                    onPressed: _switchCamera,
                    child: const Icon(Icons.cameraswitch),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    // return Scaffold(
    //   backgroundColor: ColorConstant.black,
    //   body: Stack(
    //     children: [
    //       Column(
    //         children: [
    //           SizedBox(height: 50),
    //           GestureDetector(
    //             onTapUp: (details) => _onTapToFocus(context, details),
    //             child: CameraPreview(controller!),
    //           ),
    //         ],
    //       ),
    //       // tombol ambil foto
    //       Align(
    //         alignment: Alignment.bottomCenter,
    //         child: Padding(
    //           padding: const EdgeInsets.all(20),
    //           child: FloatingActionButton(
    //             onPressed: _captureImage,
    //             child: const Icon(Icons.camera),
    //           ),
    //         ),
    //       ),
    //       // tombol switch kamera
    //       Align(
    //         alignment: Alignment.topRight,
    //         child: Padding(
    //           padding: const EdgeInsets.all(20),
    //           child: FloatingActionButton(
    //             mini: true,
    //             onPressed: _switchCamera,
    //             child: const Icon(Icons.cameraswitch),
    //           ),
    //         ),
    //       ),
    //       // tombol flash
    //       Align(
    //         alignment: Alignment.topLeft,
    //         child: Padding(
    //           padding: const EdgeInsets.all(20),
    //           child: FloatingActionButton(
    //             mini: true,
    //             onPressed: _toggleFlash,
    //             child: Icon(currentFlashMode == FlashMode.torch ? Icons.flash_on : Icons.flash_off),
    //           ),
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}
