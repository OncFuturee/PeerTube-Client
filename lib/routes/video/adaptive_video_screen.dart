import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/routes/video/video_full_screen.dart';
import 'package:peertube/routes/video/video_loading_screen.dart';
import 'package:peertube/routes/video/video_screen.dart';
import 'package:peertube/shared/shared.dart';

final playerPositionProvider = StateProvider<Offset?>(
  (_) => null,
  name: 'playerPositionProvider',
);

class AdaptiveVideoScreen extends ConsumerStatefulWidget {
  final String videoUuid;
  final Video? video;
  final Uri? url;
  final int? startTime;
  final int? endTime;

  const AdaptiveVideoScreen({
    required this.videoUuid,
    this.video,
    this.url,
    this.startTime,
    this.endTime,
    super.key,
  });

  @override
  ConsumerState<AdaptiveVideoScreen> createState() =>
      _AdaptiveVideoScreenState();
}

class _AdaptiveVideoScreenState extends ConsumerState<AdaptiveVideoScreen> {
  final GlobalKey key1 = GlobalKey();

  bool _isInit = false;
  VideoDetails? _videoDetails;
  String? _error;

  @override
  void initState() {
    super.initState();

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.portraitUp,
    ]);
    _loadVideoDetails();
  }

  Future<void> _loadVideoDetails() async {
    if (ref.read(selectedVideoDetailsProvider)?.uuid != widget.videoUuid) {
      try {
        await ref
            .read(selectedVideoDetailsProvider.notifier)
            .loadSelectedVideo(
              videoUuid: widget.videoUuid,
              url: widget.url,
              startTime: widget.startTime,
              endTime: widget.endTime,
            );
      } on Exception catch (e) {
        setState(() {
          _error = e.toString();
        });
        return;
      }
    }
    setState(() {
      _isInit = true;
      _videoDetails = ref.read(selectedVideoDetailsProvider);
    });
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.dispose();
  }

  @override
  void deactivate() {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.deactivate();
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && key1.currentContext != null) {
        final renderBox = key1.currentContext!.findRenderObject() as RenderBox?;
        if (renderBox != null && renderBox.hasSize) {
          ref.read(playerPositionProvider.notifier).state = renderBox
              .localToGlobal(Offset.zero);
        }
      }
    });

    if (_error != null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            iconSize: 30.0,
            icon: const Icon(Icons.keyboard_arrow_down),
            onPressed: () {
              final navigator = Navigator.of(context);
              if (navigator.canPop()) {
                navigator.pop();
              } else {
                GoRouter.of(context).go('/platform');
              }
            },
          ),
          title: ContextualAppBarTitle(),
          actions: const [AccountAction()],
        ),
        body: Center(
          child: Text(_error!, style: Theme.of(context).textTheme.bodyLarge),
        ),
      );
    }

    if (!_isInit) {
      return VideoLoadingScreen(
        videoUuid: widget.videoUuid,
        video: widget.video,
      );
    }

    if (ref.watch(currentOrientationProvider) == Orientation.landscape ||
        ref.watch(isFullScreenProvider)) {
      return VideoFullScreen();
    }
    return VideoScreen(
      videoUuid: widget.videoUuid,
      videoDetails: _videoDetails!,
      key1: key1,
    );
  }
}
