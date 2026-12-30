import 'package:video_player/video_player.dart';

VideoPlayerController createPlatformVideoController(String videoPath) {
  return VideoPlayerController.networkUrl(
    Uri.parse(videoPath),
  );
}
