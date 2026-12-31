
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

 final FilePickerAndroid filePickerAndroid = FilePickerAndroid();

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

    final selectedFiles = await filePickerAndroid.pickFile(
  openMultiple:
      params.mode == FileSelectorMode.openMultiple,
  acceptTypes: ['video/*'],
);

debugPrint('TENNIS IQ FILE RESULT: $selectedFiles');

if (selectedFiles.isNotEmpty) {
  final firstFile = selectedFiles.first;
  final fileUri = Uri.tryParse(firstFile);
  final scheme = fileUri?.scheme ?? 'unknown';

  if (mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'File diterima. Format alamat: $scheme',
        ),
      ),
    );
  }
} else {
  if (mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Tidak ada alamat file yang diterima.'),
      ),
    );
  }
}

return selectedFiles;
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
        // HEADER UTAMA
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          color: const Color(0xFF14271F),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'TENNIS IQ • AI ANALYSIS',
                      style: TextStyle(
                        color: Color(0xFFC8F169),
                        fontSize: 10,
                        letterSpacing: 1.1,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Stroke Analysis',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF263D30),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.analytics_outlined,
                  color: Color(0xFFC8F169),
                  size: 21,
                ),
              ),
            ],
          ),
        ),

        // HALAMAN ANALISIS
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SizedBox(
                width: constraints.maxWidth,
                height: constraints.maxHeight,
                child: Stack(
                  children: [
                    WebViewWidget(
                      controller: controller,
                    ),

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
              );
            },
          ),
        ),
      ],
    ),
  );
}
