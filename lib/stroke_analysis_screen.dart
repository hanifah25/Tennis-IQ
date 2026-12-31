
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:file_picker_android/file_picker_android.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

class StrokeAnalysisScreen extends StatefulWidget {
  const StrokeAnalysisScreen({super.key});

  @override
  State<StrokeAnalysisScreen> createState() =>
      _StrokeAnalysisScreenState();
}

class _StrokeAnalysisScreenState
    extends State<StrokeAnalysisScreen> {
  late final WebViewController controller;

  bool isLoading = true;
  String? errorMessage;

  final FilePickerAndroid filePicker =
      FilePickerAndroid();

  static const String spaceUrl =
      'https://hanifah-tennis-iq-ai.hf.space';

  @override
  void initState() {
    super.initState();
    setupWebView();
  }

  Future<void> setupWebView() async {
    controller = WebViewController();

    await controller.setJavaScriptMode(
      JavaScriptMode.unrestricted,
    );

    await controller.setNavigationDelegate(
      NavigationDelegate(
        onPageStarted: (url) {
          if (mounted) {
            setState(() {
              isLoading = true;
              errorMessage = null;
            });
          }
        },
        onPageFinished: (url) {
          if (mounted) {
            setState(() {
              isLoading = false;
            });
          }
        },
        onWebResourceError: (error) {
          if (mounted && error.isForMainFrame == true) {
            setState(() {
              isLoading = false;
              errorMessage = error.description;
            });
          }
        },
      ),
    );

    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidController =
          controller.platform as AndroidWebViewController;

      await androidController.setAllowFileAccess(true);
      await androidController.setAllowContentAccess(true);

      
await androidController.setOnShowFileSelector(
  (params) async {
    if (params.mode == FileSelectorMode.save) {
      return <String>[];
    }

    try {
      final selectedFiles =
          await filePickerAndroid.pickFile(
        openMultiple:
            params.mode == FileSelectorMode.openMultiple,
        acceptTypes: ['video/*'],
      );

      debugPrint(
        'TENNIS IQ SELECTED FILES: $selectedFiles',
      );

      if (selectedFiles.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Video belum berhasil dipilih.'),
            ),
          );
        }
        return <String>[];
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${selectedFiles.length} file berhasil dipilih.',
            ),
          ),
        );
      }

      return selectedFiles;
    } catch (e) {
      debugPrint('TENNIS IQ UPLOAD ERROR: $e');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Upload error: $e'),
          ),
        );
      }

      return <String>[];
    }
  },
);

    }

    await controller.loadRequest(Uri.parse(spaceUrl));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: const Color(0xFF14271F),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'STROKE ANALYSIS',
                  style: TextStyle(
                    color: Color(0xFFC8F169),
                    letterSpacing: 2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Analyze your technique.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Powered by Tennis IQ AI v4.0',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                WebViewWidget(controller: controller),

                if (isLoading)
                  const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFFC8F169),
                    ),
                  ),

                if (errorMessage != null)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.wifi_off,
                            color: Colors.redAccent,
                            size: 45,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Unable to load Tennis IQ AI',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            errorMessage!,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              controller.reload();
                            },
                            child: const Text('Try Again'),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
