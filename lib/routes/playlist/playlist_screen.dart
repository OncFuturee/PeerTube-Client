import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/routes/library/library_screen.dart';
import 'package:peertube/shared/shared.dart';
import 'package:share_plus/share_plus.dart';

class PlaylistScreen extends ConsumerWidget {
  final String playlistUuid;
  const PlaylistScreen({super.key, required this.playlistUuid});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlistDatasource = ref.read(playlistDatasourceProvider);

    return Scaffold(
      appBar: AppBar(),
      body: AsyncValueWidget(
        value: ref.watch(currentConnectedAccountProvider),
        dataBuilder: (account) => CustomFutureBuilder<Playlist>(
          future: playlistDatasource.fetchPlaylist(playlistUuid),
          onData: (playlist) {
            final host = account.isLocal
                ? ref.watch(currentPlatformNonNullableProvider).host
                : account.host;

            final thumbnailUrl = playlist.thumbnailPath != null
                ? buildUri(host, playlist.thumbnailPath!).toString()
                : playlist.embedPath != null
                ? buildUri(host, playlist.embedPath!).toString()
                : null;

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 350,
                        child: Stack(
                          children: [
                            if (thumbnailUrl != null)
                              Positioned.fill(
                                child: CustomCachedNetworkImage(
                                  imageUrl: thumbnailUrl,
                                  excludeSemantics: true,
                                ),
                              ),
                            Positioned.fill(
                              child: ClipRect(
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 10,
                                    sigmaY: 10,
                                  ),
                                  child: Container(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondary
                                        .withValues(alpha: 0.4),
                                  ),
                                ),
                              ),
                            ),
                            if (thumbnailUrl != null)
                              Align(
                                alignment: Alignment.topCenter,
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: CustomCachedNetworkImage(
                                      imageUrl: thumbnailUrl,
                                      height: 180,
                                      width: double.infinity,
                                      semanticLabel: t(
                                        context,
                                      )!.playlistThumbnail,
                                    ),
                                  ),
                                ),
                              ),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      Theme.of(context).colorScheme.secondary,
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      playlist.displayName,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge,
                                    ),
                                    const SizedBox(height: 8),
                                    PrivacyBadge(privacy: playlist.privacy.id),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        if (playlist.videoChannel != null) ...[
                                          AvatarBuilder(
                                            host: host,
                                            name: playlist
                                                .videoChannel!
                                                .displayName,
                                            actorImageList:
                                                playlist.videoChannel!.avatars,
                                            size: 25.0,
                                            isDark: true,
                                            borderWidth: 1.0,
                                            borderRadius: 4.0,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            playlist.videoChannel!.displayName,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium,
                                          ),
                                        ],
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      t(context)!.totalVideos(
                                        playlist.videosLength.toString(),
                                      ),
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            // TextButton(
                            //   onPressed: () {},
                            //   child: Padding(
                            //     padding: const EdgeInsets.symmetric(
                            //       horizontal: 16.0,
                            //     ),
                            //     child: Row(
                            //       children: [
                            //         Icon(LucideIcons.play),
                            //         const SizedBox(width: 4),
                            //         Text(t(context)!.playAll),
                            //       ],
                            //     ),
                            //   ),
                            // ),
                            const Spacer(),
                            (account.username == playlist.ownerAccount.name &&
                                    account.host ==
                                        playlist.ownerAccount.host &&
                                    playlist.type.id != PlaylistType.watchLater)
                                ? CustomPopupMenuButton<String>(
                                    onSelected: (value) async {
                                      switch (value) {
                                        case 'delete-playlist':
                                          final success = await showDialog<bool>(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return CustomAlertDialog(
                                                title: t(
                                                  context,
                                                )!.deletePlaylist,
                                                textContent: t(
                                                  context,
                                                )!.deletePlaylistConfirmation,
                                                onConfirm: () async {
                                                  await ref
                                                      .read(
                                                        playlistDatasourceProvider,
                                                      )
                                                      .deletePlaylist(
                                                        playlist.id,
                                                      );
                                                },
                                              );
                                            },
                                          );
                                          if (true == success) {
                                            ref
                                                    .read(
                                                      libraryScreenKeyProvider
                                                          .notifier,
                                                    )
                                                    .state =
                                                UniqueKey();
                                            if (context.mounted) {
                                              Navigator.pop(context);
                                            }
                                          }
                                          break;
                                        case 'update-playlist':
                                          GoRouter.of(context).push(
                                            '/playlists/edit/${playlist.uuid}',
                                          );
                                          break;
                                        case 'share':
                                          SharePlus.instance.share(
                                            ShareParams(
                                              uri: buildUri(
                                                host,
                                                '/w/p/${playlist.shortUUID}',
                                              ),
                                            ),
                                          );
                                          break;
                                      }
                                    },
                                    itemBuilder: (context) => [
                                      PopupMenuItem<String>(
                                        value: 'delete-playlist',
                                        child: ListTile(
                                          title: Text(
                                            t(context)!.deletePlaylist,
                                          ),
                                          leading: const Icon(
                                            LucideIcons.trash,
                                          ),
                                        ),
                                      ),
                                      PopupMenuItem<String>(
                                        value: 'update-playlist',
                                        child: ListTile(
                                          title: Text(
                                            t(context)!.updatePlaylist,
                                          ),
                                          leading: const Icon(
                                            LucideIcons.pencil,
                                          ),
                                        ),
                                      ),
                                      PopupMenuItem<String>(
                                        value: 'share',
                                        child: ListTile(
                                          title: Text(t(context)!.share),
                                          leading: const Icon(
                                            LucideIcons.share2,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : IconButton(
                                    onPressed: () => SharePlus.instance.share(
                                      ShareParams(
                                        uri: buildUri(
                                          host,
                                          '/w/p/${playlist.shortUUID}',
                                        ),
                                      ),
                                    ),
                                    icon: Icon(LucideIcons.share),
                                  ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
                PlaylistElementsSliverList(host: host, playlist: playlist),
              ],
            );
          },
        ),
      ),
    );
  }
}
