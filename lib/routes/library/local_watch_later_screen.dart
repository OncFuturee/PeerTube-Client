import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/shared/shared.dart';

class WatchLaterScreen extends ConsumerStatefulWidget {
  const WatchLaterScreen({super.key});

  @override
  ConsumerState<WatchLaterScreen> createState() => _WatchLaterScreenState();
}

class _WatchLaterScreenState extends ConsumerState<WatchLaterScreen> {
  bool _isEditing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t(context)!.watchLater),
        actions: [
          if (_isEditing)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: () => showDialog<bool>(
                context: context,
                builder: (BuildContext context) {
                  return CustomAlertDialog(
                    title: t(context)!.deleteAll,
                    textContent: t(context)!.deleteAllConfirmation,
                    onConfirm: () async {
                      ref
                          .read(localWatchLaterPlaylistProvider.notifier)
                          .clearWatchLater();
                    },
                  );
                },
              ),
            ),
          IconButton(
            icon: Icon(
              _isEditing ? LucideIcons.check : LucideIcons.pencil,
              semanticLabel: t(context)!.edit,
            ),
            onPressed: _toggleEditing,
          ),
        ],
      ),
      body: AsyncValueWidget(
        value: ref.watch(localWatchLaterPlaylistProvider),
        dataBuilder: (watchLaterList) {
          return watchLaterList.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/sepia/pointing.png',
                        height: 150.0,
                        semanticLabel: t(context)!.sepiaPointing,
                      ),
                      const SizedBox(height: 20.0),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: MediaQuery.of(context).size.width * 0.03,
                        ),
                        child: Text(
                          t(context)!.noVideosInWatchLaterPlaylist,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      CustomElevatedButton(
                        onPressed: () {
                          GoRouter.of(context).go('/explore');
                        },
                        child: Text(
                          t(context)!.findNewVideos,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                )
              : ReorderableListView(
                  onReorder: (oldIndex, newIndex) async => await ref
                      .read(localWatchLaterPlaylistProvider.notifier)
                      .reorderWatchLater(
                        oldIndex: oldIndex,
                        newIndex: newIndex,
                      ),
                  children: watchLaterList
                      .asMap()
                      .map(
                        (index, element) => MapEntry(
                          index,
                          LocalVideoListTile(
                            key: ValueKey(element.videoUuid),
                            onTap: () async {
                              final success = await ref
                                  .read(currentPlatformProvider.notifier)
                                  .loadPlatformFromLocalAccount(element.host);
                              if (context.mounted) {
                                if (success) {
                                  GoRouter.of(
                                    context,
                                  ).push('/video/${element.videoUuid}');
                                } else {
                                  await showPlatformNotRespondingDialog(
                                    context,
                                    element.host,
                                  );
                                }
                              }
                            },
                            imageUrl: buildUri(
                              element.host,
                              element.previewPath ?? '',
                            ).toString(),
                            title: element.name,
                            subtitle: element.channelDisplayName,
                            isEditing: _isEditing,
                            onDelete: () => ref
                                .read(localWatchLaterPlaylistProvider.notifier)
                                .removeFromWatchLater(element.videoUuid),
                          ),
                        ),
                      )
                      .values
                      .toList(),
                );
        },
      ),
    );
  }

  void _toggleEditing() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }
}
