
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import '../video_controller_factory.dart';

class StrokeAnalysisScreen extends StatefulWidget {
  const StrokeAnalysisScreen({super.key});

  @override
  State<StrokeAnalysisScreen> createState() =>
      _StrokeAnalysisScreenState();
}

class _StrokeAnalysisScreenState extends State<StrokeAnalysisScreen> {
  final ImagePicker _picker = ImagePicker();

  VideoPlayerController? _videoController;
  bool _isLoading = false;

  Future<void> _pickVideo() async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: ImageSource.gallery,
      );

      if (video == null) return;

      setState(() {
        _isLoading = true;
      });

      final newController = createVideoController(video.path);

      await newController.initialize();

      if (!mounted) {
        await newController.dispose();
        return;
      }

      final oldController = _videoController;

      setState(() {
        _videoController = newController;
        _isLoading = false;
      });

      await oldController?.dispose();
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal membuka video: $e'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _videoController;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'STROKE ANALYSIS',
            style: TextStyle(
              color: Color(0xFFC8F169),
              letterSpacing: 2,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Analyze your technique.',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Upload your tennis video and review your strokes.',
            style: TextStyle(color: Colors.white60),
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF14271F),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.video_library_outlined,
                  size: 56,
                  color: Color(0xFFC8F169),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Stroke Video Analysis',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Select a tennis video from your gallery.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white60),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : _pickVideo,
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Upload Video'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC8F169),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.all(16),
                    ),
                  ),
                ),
                if (_isLoading) ...[
                  const SizedBox(height: 20),
                  const CircularProgressIndicator(),
                ],
              ],
            ),
          ),
          if (controller != null &&
              controller.value.isInitialized) ...[
            const SizedBox(height: 24),
            const Text(
              'YOUR VIDEO',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: controller.value.aspectRatio,
                child: VideoPlayer(controller),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: IconButton.filled(
                onPressed: () {
                  setState(() {
                    if (controller.value.isPlaying) {
                      controller.pause();
                    } else {
                      controller.play();
                    }
                  });
                },
                icon: Icon(
                  controller.value.isPlaying
                      ? Icons.pause
                      : Icons.play_arrow,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
