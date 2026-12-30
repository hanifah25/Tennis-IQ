import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class ServeLabScreen extends StatefulWidget {
  const ServeLabScreen({super.key});

  @override
  State<ServeLabScreen> createState() => _ServeLabScreenState();
}

class _ServeLabScreenState extends State<ServeLabScreen> {
  CameraController? _controller;
  bool _initializing = false;
  bool _recording = false;
  String? _savedVideo;
  String? _message;

  Future<void> _startCamera() async {
    if (_initializing) return;
    setState(() { _initializing = true; _message = null; });
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) throw Exception('No camera found on this device.');
      final camera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      final controller = CameraController(camera, ResolutionPreset.high, enableAudio: false);
      await controller.initialize();
      if (!mounted) { await controller.dispose(); return; }
      setState(() => _controller = controller);
    } catch (e) {
      if (mounted) setState(() => _message = 'Camera unavailable: $e');
    } finally {
      if (mounted) setState(() => _initializing = false);
    }
  }

  Future<void> _toggleRecording() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;
    try {
      if (!_recording) {
        await controller.startVideoRecording();
        setState(() { _recording = true; _message = 'Recording serve practice...'; });
      } else {
        final file = await controller.stopVideoRecording();
        final dir = await getApplicationDocumentsDirectory();
        final target = '${dir.path}/tennis_iq_${DateTime.now().millisecondsSinceEpoch}.mp4';
        await File(file.path).copy(target);
        setState(() {
          _recording = false;
          _savedVideo = target;
          _message = 'Video saved on this device.';
        });
      }
    } catch (e) {
      setState(() { _recording = false; _message = 'Recording error: $e'; });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ready = _controller?.value.isInitialized == true;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('SERVE LAB', style: TextStyle(color: Color(0xFFC8F169), letterSpacing: 2, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Capture your serve.', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        const Text('Use a stable phone position and keep the full court area in frame.', style: TextStyle(color: Colors.white60)),
        const SizedBox(height: 20),
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: AspectRatio(
            aspectRatio: 4 / 5,
            child: ready
                ? CameraPreview(_controller!)
                : Container(
                    color: const Color(0xFF14271F),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.videocam_outlined, size: 58, color: Color(0xFFC8F169)),
                      const SizedBox(height: 12),
                      Text(_initializing ? 'Starting camera...' : 'Camera preview'),
                      const SizedBox(height: 6),
                      const Text('Tap the button below to activate', style: TextStyle(color: Colors.white54, fontSize: 12)),
                    ]),
                  ),
          ),
        ),
        const SizedBox(height: 16),
        if (!ready)
          FilledButton.icon(
            onPressed: _initializing ? null : _startCamera,
            icon: const Icon(Icons.camera_alt),
            label: const Text('Enable camera'),
          )
        else
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: _recording ? Colors.redAccent : const Color(0xFFC8F169), foregroundColor: _recording ? Colors.white : const Color(0xFF102016)),
            onPressed: _toggleRecording,
            icon: Icon(_recording ? Icons.stop : Icons.fiber_manual_record),
            label: Text(_recording ? 'Stop recording' : 'Start recording'),
          ),
        if (_message != null) ...[
          const SizedBox(height: 12),
          Text(_message!, style: const TextStyle(color: Colors.white70)),
        ],
        if (_savedVideo != null) ...[
          const SizedBox(height: 8),
          const Text('Latest saved video', style: TextStyle(fontWeight: FontWeight.bold)),
          SelectableText(_savedVideo!, style: const TextStyle(color: Color(0xFFC8F169), fontSize: 11)),
        ],
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xFF14271F), borderRadius: BorderRadius.circular(16)),
          child: const Text(
            'Speed analysis is not enabled yet. This version records practice video only. Ball tracking, court calibration, and radar validation are required before showing a reliable km/h result.',
            style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5),
          ),
        ),
      ],
    );
  }
}
