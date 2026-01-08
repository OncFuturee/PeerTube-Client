import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/video/video.dart';

class VideoFullScreen extends ConsumerWidget {
  const VideoFullScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoController = ref.watch(myVideoPlayerControllerProvider);
    if (videoController == null || !videoController.value.isInitialized) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final landscapeFormat = videoController.value.aspectRatio >= 1.0;

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    if (landscapeFormat) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeRight,
        DeviceOrientation.landscapeLeft,
      ]);
    } else {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeRight,
        DeviceOrientation.landscapeLeft,
      ]);
    }

    // To uncomment when a solution to get auto rotate working is found
    // ref.listen(currentNativeOrientationProvider, (previous, current) {
    //   // Clicking the full-screen button sets only landscape orientations to ensure the video is displayed correctly,
    //   // even if the device is physically in portrait mode. If the user rotates the device from portrait to landscape
    //   // and back to portrait, we want to exit full-screen mode and re-enable portrait orientation.
    //   final wasLandscape =
    //       previous?.deviceOrientation == DeviceOrientation.landscapeLeft ||
    //       previous?.deviceOrientation == DeviceOrientation.landscapeRight;

    //   if ((landscapeFormat &&
    //       wasLandscape &&
    //       current.deviceOrientation == DeviceOrientation.portraitUp)) {
    //     SystemChrome.setPreferredOrientations([
    //       DeviceOrientation.landscapeLeft,
    //       DeviceOrientation.landscapeRight,
    //       DeviceOrientation.portraitUp,
    //     ]);
    //   }
    // });

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) {
          return;
        }
        ref.read(isFullScreenProvider.notifier).update((state) => false);

        SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
        SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      },
      child: FullScreenPlayer(videoController: videoController),
    );
  }
}
