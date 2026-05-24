// import 'dart:io';

// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import 'package:image/image.dart' as img;

// import '../../../../core/models/yolo_detection.dart';
// import '../../../../core/services/data_api_service.dart';
// import '../../../../core/services/session_manager.dart';
// import '../../../../core/services/yolo_tflite_service.dart';

// class LiveMonitoringScreen extends StatefulWidget {
//   const LiveMonitoringScreen({super.key});

//   @override
//   State<LiveMonitoringScreen> createState() => _LiveMonitoringScreenState();
// }

// class _LiveMonitoringScreenState extends State<LiveMonitoringScreen> {
//   final YoloTfliteService _yoloService = YoloTfliteService();

//   CameraController? _cameraController;

//   bool _isCameraReady = false;
//   bool _isModelReady = false;
//   bool _isMonitoring = false;
//   bool _isProcessing = false;

//   YoloDetection? _latestDetection;
//   DateTime _lastSaved = DateTime.now();

//   @override
//   void initState() {
//     super.initState();
//     _initMonitoring();
//   }

//   Future<void> _initMonitoring() async {
//     await _yoloService.loadModel();
//     await _initCamera();

//     if (!mounted) return;

//     setState(() {
//       _isModelReady = true;
//     });
//   }

//   Future<void> _initCamera() async {
//     final cameras = await availableCameras();

//     final frontCamera = cameras.firstWhere(
//       (camera) => camera.lensDirection == CameraLensDirection.front,
//       orElse: () => cameras.first,
//     );

//     _cameraController = CameraController(
//       frontCamera,
//       ResolutionPreset.veryHigh,
//       enableAudio: false,
//       imageFormatGroup: ImageFormatGroup.jpeg,
//     );

//     await _cameraController!.initialize();

//     if (!mounted) return;

//     setState(() {
//       _isCameraReady = true;
//     });
//   }

//   void _startMonitoring() {
//     if (!_isCameraReady || !_isModelReady || _cameraController == null) return;

//     setState(() {
//       _isMonitoring = true;
//       _latestDetection = null;
//     });
//   }

//   void _stopMonitoring() {
//     if (!mounted) return;

//     setState(() {
//       _isMonitoring = false;
//       _latestDetection = null;
//     });
//   }

//   Future<void> _captureAndDetect() async {
//     if (_isProcessing) return;
//     if (!_isMonitoring) return;
//     if (_cameraController == null) return;
//     if (!_cameraController!.value.isInitialized) return;

//     setState(() {
//       _isProcessing = true;
//     });

//     try {
//       final file = await _cameraController!.takePicture();

//       // Save to public location (Downloads)
//       final newPath = '/sdcard/Download/test_driver.jpg';

//       await File(file.path).copy(newPath);

//       debugPrint('SAVED PUBLIC IMAGE: $newPath');
//       final bytes = await File(file.path).readAsBytes();

//       final image = img.decodeImage(bytes);
//       if (image == null) return;

//       final detections = _yoloService.runOnImage(image);
//       final top = detections.isNotEmpty ? detections.first : null;

//       if (!mounted) return;

//       setState(() {
//         _latestDetection = top;
//       });

//       if (top != null && top.isViolation) {
//         await _maybeSaveViolation(top, file.path);
//       }
//     } catch (e) {
//       debugPrint('Detection error: $e');
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isProcessing = false;
//         });
//       }
//     }
//   }

//   Future<void> _maybeSaveViolation(
//     YoloDetection detection,
//     String snapshotPath,
//   ) async {
//     final now = DateTime.now();

//     if (now.difference(_lastSaved).inSeconds < 8) return;

//     _lastSaved = now;

//     final session = SessionManager.currentSession;
//     if (session == null) return;

//     final type = detection.label
//         .trim()
//         .toUpperCase()
//         .replaceAll(' ', '_')
//         .replaceAll('-', '_');

//     try {
//       await DataApiService().createViolationFromDetection(
//         userId: session.userId,
//         type: type,
//         location: 'Live Camera',
//         snapshotUrl: snapshotPath,
//         confidence: detection.confidence * 100,
//         notes: 'Detected by on-device YOLO model.',
//       );

//       if (!mounted) return;

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             '$type detected ${(detection.confidence * 100).toStringAsFixed(1)}%',
//           ),
//         ),
//       );
//     } catch (e) {
//       debugPrint('Save violation error: $e');
//     }
//   }

//   @override
//   void dispose() {
//     _cameraController?.dispose();
//     _yoloService.close();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final session = SessionManager.currentSession;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Live Monitoring'),
//       ),
//       body: !_isCameraReady || !_isModelReady
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 Expanded(
//                   child: Stack(
//                     children: [
//                       Positioned.fill(
//                         child: CameraPreview(_cameraController!),
//                       ),
//                       Positioned(
//                         top: 16,
//                         left: 16,
//                         child: _statusBadge(),
//                       ),
//                       Positioned(
//                         bottom: 16,
//                         left: 16,
//                         right: 16,
//                         child: _detectionCard(session?.fullName ?? 'Driver'),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     children: [
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton.icon(
//                           onPressed:
//                               _isMonitoring ? _stopMonitoring : _startMonitoring,
//                           icon: Icon(
//                             _isMonitoring
//                                 ? Icons.stop_circle_outlined
//                                 : Icons.play_circle_outline,
//                           ),
//                           label: Text(
//                             _isMonitoring
//                                 ? 'Stop Monitoring'
//                                 : 'Start Monitoring',
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       SizedBox(
//                         width: double.infinity,
//                         child: OutlinedButton.icon(
//                           onPressed: !_isMonitoring || _isProcessing
//                               ? null
//                               : _captureAndDetect,
//                           icon: const Icon(Icons.camera_alt_outlined),
//                           label: Text(
//                             _isProcessing
//                                 ? 'Detecting...'
//                                 : 'Capture & Detect',
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }

//   Widget _statusBadge() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
//       decoration: BoxDecoration(
//         color: _isMonitoring ? Colors.green : Colors.grey,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         _isMonitoring ? 'ACTIVE' : 'STOPPED',
//         style: const TextStyle(
//           color: Colors.white,
//           fontWeight: FontWeight.w700,
//         ),
//       ),
//     );
//   }

//   Widget _detectionCard(String driverName) {
//     final detection = _latestDetection;

//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.black.withOpacity(0.65),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             driverName,
//             style: const TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//           const SizedBox(height: 8),
//           if (detection == null)
//             const Text(
//               'Normal driving / No violation detected',
//               style: TextStyle(
//                 color: Colors.green,
//                 fontWeight: FontWeight.w600,
//               ),
//             )
//           else
//             Text(
//               '${detection.label.toUpperCase()} • ${(detection.confidence * 100).toStringAsFixed(1)}%',
//               style: const TextStyle(
//                 color: Colors.redAccent,
//                 fontSize: 18,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

import '../../../../core/models/yolo_detection.dart';
import '../../../../core/services/data_api_service.dart';
import '../../../../core/services/session_manager.dart';
import '../../../../core/services/yolo_tflite_service.dart';

class LiveMonitoringScreen extends StatefulWidget {
  const LiveMonitoringScreen({super.key});

  @override
  State<LiveMonitoringScreen> createState() => _LiveMonitoringScreenState();
}

class _LiveMonitoringScreenState extends State<LiveMonitoringScreen> {
  final YoloTfliteService _yoloService = YoloTfliteService();

  CameraController? _cameraController;

  bool _isCameraReady = false;
  bool _isModelReady = false;
  bool _isMonitoring = false;
  bool _isProcessing = false;

  Timer? _timer;
  Timer? _labelHoldTimer;

  YoloDetection? _latestDetection;

  DateTime _lastSaved = DateTime.now();

  @override
  void initState() {
    super.initState();
    _initMonitoring();
  }

  Future<void> _initMonitoring() async {
    await _yoloService.loadModel();
    await _initCamera();

    if (!mounted) return;

    setState(() {
      _isModelReady = true;
    });
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();

    final frontCamera = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    _cameraController = CameraController(
      frontCamera,
      ResolutionPreset.veryHigh,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    await _cameraController!.initialize();

    if (!mounted) return;

    setState(() {
      _isCameraReady = true;
    });
  }

  void _startMonitoring() {
    if (!_isCameraReady || !_isModelReady || _cameraController == null) return;
    if (_isMonitoring) return;

    setState(() {
      _isMonitoring = true;
      _latestDetection = null;
    });

    _timer = Timer.periodic(
      const Duration(seconds: 7),
      (_) => _captureAndDetect(),
    );

    _captureAndDetect();
  }

  void _stopMonitoring() {
    _timer?.cancel();
    _timer = null;

    _labelHoldTimer?.cancel();
    _labelHoldTimer = null;

    if (!mounted) return;

    setState(() {
      _isMonitoring = false;
      _isProcessing = false;
      _latestDetection = null;
    });
  }

  Future<void> _captureAndDetect() async {
    if (_isProcessing) return;
    if (!_isMonitoring) return;
    if (_cameraController == null) return;
    if (!_cameraController!.value.isInitialized) return;

    if (!mounted) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      final file = await _cameraController!.takePicture();

      final bytes = await File(file.path).readAsBytes();
      final image = img.decodeImage(bytes);
      if (image == null) return;

      final detections = _yoloService.runOnImage(image);
      final top = detections.isNotEmpty ? detections.first : null;

      if (!mounted) return;

      if (top != null) {
        setState(() {
          _latestDetection = top;
        });

        _labelHoldTimer?.cancel();
        _labelHoldTimer = Timer(const Duration(seconds: 4), () {
          if (!mounted) return;
          setState(() {
            _latestDetection = null;
          });
        });

        if (top.isViolation) {
          await _maybeSaveViolation(top, file.path);
        }
      }
    } catch (e) {
      debugPrint('Detection error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  Future<void> _maybeSaveViolation(
    YoloDetection detection,
    String snapshotPath,
  ) async {
    final now = DateTime.now();

    if (now.difference(_lastSaved).inSeconds < 8) return;

    _lastSaved = now;

    final session = SessionManager.currentSession;
    if (session == null) return;

    final type = detection.label
        .trim()
        .toUpperCase()
        .replaceAll(' ', '_')
        .replaceAll('-', '_');

    try {
      await DataApiService().createViolationFromDetection(
        userId: session.userId,
        type: type,
        location: 'Live Camera',
        snapshotUrl: snapshotPath,
        confidence: detection.confidence * 100,
        notes: 'Detected by on-device YOLO model.',
      );
    } catch (e) {
      debugPrint('Save violation error: $e');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _labelHoldTimer?.cancel();
    _cameraController?.dispose();
    _yoloService.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = SessionManager.currentSession;

    return Scaffold(
      appBar: AppBar(title: const Text('Live Monitoring')),
      body: !_isCameraReady || !_isModelReady
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(child: CameraPreview(_cameraController!)),
                      Positioned(top: 16, left: 16, child: _statusBadge()),
                      Positioned(
                        bottom: 16,
                        left: 16,
                        right: 16,
                        child: _detectionCard(session?.fullName ?? 'Driver'),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _isMonitoring
                          ? _stopMonitoring
                          : _startMonitoring,
                      icon: Icon(
                        _isMonitoring
                            ? Icons.stop_circle_outlined
                            : Icons.play_circle_outline,
                      ),
                      label: Text(
                        _isMonitoring ? 'Stop Monitoring' : 'Start Monitoring',
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _statusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: _isMonitoring ? Colors.green : Colors.grey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _isMonitoring ? (_isProcessing ? 'DETECTING...' : 'ACTIVE') : 'STOPPED',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _detectionCard(String driverName) {
    final detection = _latestDetection;

    final isNormal = detection == null;
    final label = isNormal ? 'NORMAL DRIVING' : detection.label.toUpperCase();

    final confidence = isNormal
        ? ''
        : ' • ${(detection.confidence * 100).toStringAsFixed(1)}%';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.65),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            driverName,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$label$confidence',
            style: TextStyle(
              color: isNormal ? Colors.greenAccent : Colors.redAccent,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}