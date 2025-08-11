import 'dart:async';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../models/atm_location.dart';
import '../services/asset_loader.dart';
import '../services/location_service.dart';
import '../services/permissions.dart';
import '../widgets/mask_overlay.dart';
import '../widgets/indicators.dart';
import 'review_screen.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});
  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> with WidgetsBindingObserver {
  CameraController? controller;
  List<CameraDescription>? cameras;
  bool ready = false;
  bool isSharp = false; // placeholder, no real-time calculation yet
  bool isLevel = true;  // placeholder
  AtmLocation? nearest;
  double defaultAspect = 1.6;
  List<AtmLocation> atms = [];

  @override
  void initState() {
    super.initState();
    _setup();
  }

  Future<void> _setup() async {
    final granted = await AppPermissions.requestCameraAndLocation();
    if (!granted) return;
    final ok = await LocationService.ensureLocationEnabled();
    if (!ok) return;
    atms = await AssetLoader.loadAtmData();
    final pos = await LocationService.currentPosition();
    nearest = LocationService.findNearestAtm(pos, atms) ?? AtmLocation(id: 0, modelName: 'Default', latitude: 0, longitude: 0, aspectRatio: defaultAspect);
    cameras = await availableCameras();
    final back = cameras!.firstWhere((c) => c.lensDirection == CameraLensDirection.back, orElse: () => cameras!.first);
    controller = CameraController(back, ResolutionPreset.high, enableAudio: false, imageFormatGroup: ImageFormatGroup.jpeg);
    await controller!.initialize();
    await controller!.setFlashMode(FlashMode.auto);
    setState(() => ready = true);
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ar = (nearest?.aspectRatio ?? defaultAspect).toDouble();
    return Scaffold(
      body: SafeArea(
        child: !ready || controller == null
            ? const Center(child: CircularProgressIndicator())
            : Stack(
                children: [
                  Center(child: AspectRatio(aspectRatio: controller!.value.aspectRatio, child: CameraPreview(controller!))),
                  RectMaskOverlay(aspectRatio: ar),
                  Positioned(top: 16, left: 0, right: 0, child: Center(child: LevelIndicator(isLevel: isLevel))),
                  Positioned(top: 56, left: 0, right: 0, child: Center(child: SharpnessIndicator(isSharp: isSharp))),
                  Positioned(
                    bottom: 24,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (!controller!.value.isInitialized) return;
                          final file = await controller!.takePicture();
                          if (!context.mounted) return;
                          final saved = await Navigator.push<String?>(context, MaterialPageRoute(builder: (_) => ReviewScreen(imagePath: file.path)));
                          if (saved != null && context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Image saved with timestamp.')));
                          }
                        },
                        style: ElevatedButton.styleFrom(shape: const CircleBorder(), padding: const EdgeInsets.all(20)),
                        child: const Icon(Icons.camera, size: 32),
                      ),
                    ),
                  )
                ],
              ),
      ),
    );
  }
}
