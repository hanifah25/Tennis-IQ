import 'package:video_player/video_player.dart';

VideoPlayerController createPlatformVideoController(String videoPath) {
  throw UnsupportedError(
    'Video playback is not supported on this platform.',
  );
}
