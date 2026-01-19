// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/custom_code/widgets/index.dart';
import '/flutter_flow/custom_functions.dart';

import 'dart:convert';
import 'dart:typed_data';
import 'package:camera/camera.dart';

class CameraPhoto extends StatefulWidget {
  const CameraPhoto({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  State<CameraPhoto> createState() => _CameraPhotoState();
}

class _CameraPhotoState extends State<CameraPhoto> {
  CameraController? _controller;
  Future<void>? _initFuture;
  bool _isCapturing = false;

  @override
  void initState() {
    super.initState();
    _initFuture = _initCamera();
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) return;

    // اختر الخلفية إن وجدت
    CameraDescription selected = cameras.first;
    for (final c in cameras) {
      if (c.lensDirection == CameraLensDirection.back) {
        selected = c;
        break;
      }
    }

    final controller = CameraController(
      selected,
      ResolutionPreset.high,
      enableAudio: false,
    );

    _controller = controller;
    await controller.initialize();
    if (mounted) setState(() {});
  }

  Future<void> _takePhotoIfRequested() async {
    final controller = _controller;
    if (controller == null) return;
    if (!controller.value.isInitialized) return;
    if (_isCapturing) return;

    if (FFAppState().makePhoto == true) {
      _isCapturing = true;
      try {
        final file = await controller.takePicture();
        final bytes = await file.readAsBytes();
        final base64Str = base64Encode(bytes);

        FFAppState().update(() {
          FFAppState().fileBase64 = base64Str;
          FFAppState().makePhoto = false;
        });
      } catch (_) {
        // تقدر تخزن error state لو حبيت
      } finally {
        _isCapturing = false;
      }
    }
  }

  @override
  void didUpdateWidget(covariant CameraPhoto oldWidget) {
    super.didUpdateWidget(oldWidget);
    // شغل الالتقاط بعد التحديث مباشرة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _takePhotoIfRequested();
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.width ?? double.infinity;
    final h = widget.height ?? 300;

    return SizedBox(
      width: w,
      height: h,
      child: FutureBuilder<void>(
        future: _initFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          final controller = _controller;
          if (controller == null || !controller.value.isInitialized) {
            return const Center(child: Text('Camera not available'));
          }

          return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CameraPreview(controller),
          );
        },
      ),
    );
  }
}
