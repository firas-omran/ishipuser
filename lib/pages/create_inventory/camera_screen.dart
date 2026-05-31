import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';

import '../../api/error_handler.dart';
import 'controller.dart';

class CameraScreen extends StatefulWidget {
  final CreateInventoryPageController controller;
  final int index;

  CameraScreen({required this.controller, required this.index});

  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController _cameraController;
  bool _isCameraReady = false;
  double _currentZoomLevel = 1.0;
  bool _isFlashOn = false;
  RxBool showOverlay = true.obs; // للتحكم في عرض الصورة التوجيهية

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    _cameraController = CameraController(
      cameras[0], // الكاميرا الخلفية
      ResolutionPreset.medium,
    );
    try {
      await _cameraController.initialize();
      setState(() {
        _isCameraReady = true;
      });
    } catch (e) {
      print("Error initializing camera: $e");
      ErrorHandler(exception: e).handlelError();
    }
  }

  @override
  void dispose() {
    _cameraController.dispose();
    super.dispose();
  }

  void toggleOverlay() {
    showOverlay.value = !showOverlay.value;
  }

  void _toggleFlash() {
    setState(() {
      _isFlashOn = !_isFlashOn;
      _cameraController
          .setFlashMode(_isFlashOn ? FlashMode.torch : FlashMode.off);
    });
  }

  void _onScaleUpdate(ScaleUpdateDetails details) async {
    if (_isCameraReady) {
      final double minZoom = await _cameraController.getMinZoomLevel();
      final double maxZoom = await _cameraController.getMaxZoomLevel();
      double newZoomLevel = _currentZoomLevel * details.scale;
      newZoomLevel = newZoomLevel.clamp(minZoom, maxZoom);
      if (newZoomLevel != _currentZoomLevel) {
        setState(() {
          _currentZoomLevel = newZoomLevel;
        });
        await _cameraController.setZoomLevel(_currentZoomLevel);
      }
    }
  }

  Future<void> _takePicture() async {
    if (_isCameraReady) {
      try {
        final XFile file = await _cameraController.takePicture();
        widget.controller.imageFiles[widget.index] = file;
        Get.back();
        widget.controller.update();
      } catch (e) {
        print("Error taking picture: $e");
        ErrorHandler(exception: e).handlelError();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isCameraReady) {
      return Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      backgroundColor: Colors.black, // خلفية سوداء على كامل الشاشة
      body: GestureDetector(
        onScaleUpdate: _onScaleUpdate,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // معاينة الكاميرا
            Center(
              child: Transform.rotate(
                angle: 0, // يمكنك تعديل هذا القيمة لتدوير الكاميرا (بالراديان)
                child: CameraPreview(_cameraController),
              ),
            ),
            // الصورة التوجيهية (odometer_overlay.png) مع تباين على الجزء الرئيسي
            Obx(() => showOverlay.value
                ? Center(
                    child: Opacity(
                      opacity: 0.7,
                      child: Transform.rotate(
                        angle: 0, // تدوير الصورة التوجيهية
                        child: Image.asset(
                          'assets/images/odometer_overlay1.jpg',
                          fit: BoxFit.fitHeight,
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height - 270,
                        ),
                      ),
                    ),
                  )
                : SizedBox.shrink()),
            // نص على الجانب الأيمن
            Obx(() => showOverlay.value
                ? Positioned(
                    right: 10,
                    top: MediaQuery.of(context).size.height * 0.4,
                    child: Container(
                      padding: EdgeInsets.all(8),
                      color: Colors.black.withOpacity(0.7),
                      child: Text(
                        'Odometer',
                        style: TextStyle(color: Colors.white, fontSize: 16.sp),
                      ),
                    ),
                  )
                : SizedBox.shrink()),
            // أزرار في الأعلى
            Positioned(
              top: 40,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 50.r,
                        ),
                        onPressed: () => Get.back(),
                      ),
                      Text('Go Back', style: TextStyle(color: Colors.white))
                    ],
                  ),
                  SizedBox(width: 20.w),
                  Column(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.video_library,
                          color: Colors.white,
                          size: 50.r,
                        ),
                        onPressed: toggleOverlay,
                      ),
                      Text('Show Reel', style: TextStyle(color: Colors.white))
                    ],
                  ),
                ],
              ),
            ),
            // أزرار في الأسفل
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.camera,
                          color: Colors.greenAccent,
                          size: 50.r,
                        ),
                        onPressed: _takePicture,
                      ),
                      Text('Capture', style: TextStyle(color: Colors.white))
                    ],
                  ),
                  SizedBox(width: 20.w),
                  Column(
                    children: [
                      IconButton(
                        icon: Icon(
                          _isFlashOn ? Icons.flash_on : Icons.flash_off,
                          color: Colors.yellowAccent,
                          size: 50.r,
                        ),
                        onPressed: _toggleFlash,
                      ),
                      Text(_isFlashOn ? 'Flash On' : 'Flash Off',
                          style: TextStyle(color: Colors.white))
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
