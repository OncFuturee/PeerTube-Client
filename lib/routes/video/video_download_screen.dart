import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

class VideoDownloadScreen extends ConsumerStatefulWidget {
  final int downloadEntryId;
  final Video? video;
  final Uri? url;
  final int? startTime;
  final int? endTime;

  const VideoDownloadScreen({
    required this.downloadEntryId,
    this.video,
    this.url,
    this.startTime,
    this.endTime,
    super.key,
  });

  @override
  ConsumerState<VideoDownloadScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends ConsumerState<VideoDownloadScreen> {
  final GlobalKey key1 = GlobalKey();

  @override
  void initState() {
    super.initState();

    Future.microtask(
      () => ref
          .read(selectedDownloadEntryProvider.notifier)
          .loadSelectedDownloadEntry(
            downloadEntryId: widget.downloadEntryId,
            startTime: widget.startTime,
            endTime: widget.endTime,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Dismissible(
          direction: DismissDirection.down,
          key: Key(widget.downloadEntryId.toString()),
          onDismissed: (_) {
            final navigator = Navigator.of(context);
            if (navigator.canPop()) {
              navigator.pop();
            } else {
              GoRouter.of(context).go('/platform');
            }
          },
          child: AsyncValueWidget(
            value: ref.watch(currentConnectedAccountProvider),
            dataBuilder: (account) {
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
                        GoRouter.of(context).go('/library');
                      }
                    },
                  ),
                  title: Text(t(context)!.downloads),
                  actions: const [AccountAction()],
                ),
                body: Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        PeerTubeVideoPlayer(),
                        ref
                            .watch(selectedDownloadEntryProvider)
                            .when(
                              data: (downloadEntry) {
                                return VideoInfo(
                                  key: key1,
                                  video: widget.video,
                                  downloadEntry: downloadEntry,
                                  account: account,
                                );
                              },
                              loading: () => const Center(
                                child: CircularProgressIndicator(),
                              ),
                              error: (error, stack) => ErrorWidget(error),
                            ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
