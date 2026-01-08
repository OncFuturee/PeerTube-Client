import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/video/playlist/playlist_model.dart';
import 'package:peertube/features/video/playlist/playlist_privacy_badge.dart';
import 'package:peertube/features/video/playlist/playlist_providers.dart';
import 'package:peertube/features/video/video_providers.dart';
import 'package:peertube/shared/shared.dart';

Future<void> handleSaveToPlaylist(
  BuildContext context, {
  required String videoUuid,
}) async {
  showModalBottomSheet(
    context: Navigator.of(context, rootNavigator: true).context,
    builder: (BuildContext context) {
      return SaveToPlaylistWidget(videoUuid: videoUuid);
    },
  );
}

class SaveToPlaylistWidget extends ConsumerStatefulWidget {
  final String videoUuid;

  const SaveToPlaylistWidget({super.key, required this.videoUuid});

  @override
  ConsumerState<SaveToPlaylistWidget> createState() =>
      _SaveToPlaylistWidgetState();
}

class _SaveToPlaylistWidgetState extends ConsumerState<SaveToPlaylistWidget> {
  late Future<List<Playlist>> _playlistsFuture;
  late Future<List<PlaylistElement>> _existsMapFuture;
  late int videoId;

  final Map<int, int> _selectedMap = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _playlistsFuture = _fetchPlaylists();
    _existsMapFuture = _fetchExistsMap();
  }

  Future<List<Playlist>> _fetchPlaylists() async {
    final account = await ref.read(currentConnectedAccountProvider.future);
    final String accountHandle = account.username;
    return ref
        .read(playlistDatasourceProvider)
        .fetchPlaylistsFromAccount(accountHandle);
  }

  Future<List<PlaylistElement>> _fetchExistsMap() async {
    final video = await ref
        .read(videoDatasourceProvider)
        .fetchVideo(widget.videoUuid);
    videoId = video.id;
    final result = await ref
        .read(playlistDatasourceProvider)
        .checkVideoExistsInPlaylist([videoId]);
    return result[videoId] ?? [];
  }

  Future<void> _togglePlaylist(Playlist playlist, bool newValue) async {
    try {
      final playlistDatasource = ref.read(playlistDatasourceProvider);
      if (newValue) {
        final id = await playlistDatasource.addVideoInPlaylist(
          playlistId: playlist.id,
          videoId: videoId,
        );
        setState(() {
          _selectedMap[playlist.id] = id;
        });
      } else {
        await playlistDatasource.deleteVideoFromPlaylist(
          playlist.id,
          _selectedMap[playlist.id]!,
        );
        setState(() {
          _selectedMap.remove(playlist.id);
        });
      }
      if (!mounted) return;

      CustomSnackbar.show(
        context,
        message: newValue
            ? t(context)!.videoAddedInPlaylist(playlist.displayName)
            : t(context)!.videoRemovedFromPlaylist(playlist.displayName),
        isSuccess: true,
      );
    } catch (e) {
      if (!mounted) return;
      CustomSnackbar.show(context, message: e.toString(), isSuccess: false);
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomFutureBuilder<List<Playlist>>(
      future: _playlistsFuture,
      onData: (playlists) {
        return CustomFutureBuilder<List<PlaylistElement>>(
          future: _existsMapFuture,
          onData: (existsList) {
            if (_selectedMap.isEmpty) {
              for (final playlist in playlists) {
                try {
                  final playlistElementId = existsList
                      .firstWhere((e) => e.playlistId == playlist.id)
                      .playlistElementId;
                  _selectedMap[playlist.id] = playlistElementId;
                } catch (_) {}
              }
            }
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        t(context)!.saveVideoTo,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      SizedBox(width: 24),
                      Flexible(
                        child: TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            GoRouter.of(context).push('/playlists/add');
                          },
                          child: Text(
                            t(context)!.newPlaylist,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: playlists.length,
                    itemBuilder: (context, index) {
                      final playlist = playlists[index];
                      final isChecked = _selectedMap.containsKey(playlist.id);
                      return ListTile(
                        onTap: () async {
                          final newValue = !isChecked;
                          await _togglePlaylist(playlist, newValue);
                        },
                        leading: Checkbox(
                          value: isChecked,
                          onChanged: (value) async {
                            final newValue = value ?? false;
                            await _togglePlaylist(playlist, newValue);
                          },
                          semanticLabel: t(context)!
                              .saveVideoToPlaylistDisplayname(
                                playlist.displayName,
                              ),
                        ),
                        title: Text(playlist.displayName),
                        trailing: PrivacyBadge(privacy: playlist.privacy.id),
                      );
                    },
                  ),
                ),
                Divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: ListTile(
                    onTap: () => Navigator.of(context).pop(),
                    title: Text(t(context)!.done),
                    leading: Icon(LucideIcons.check),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
