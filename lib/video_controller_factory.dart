

import 'package:flutter/foundation.dart';
import 'package:video_player/video_player.dart';

VideoPlayerController createVideoController(String videoPath) {
  if (kIsWeb) {
    return VideoPlayerController.networkUrl(
      Uri.parse(videoPath),
    );
  }

  return VideoPlayerController.file(
    // File controller akan kita tangani pada platform non-Web.
    throw UnsupportedError(
      'Gunakan controller file pada platform non-Web.',
    ),
  );
}
