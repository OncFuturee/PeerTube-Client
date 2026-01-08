import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:path/path.dart' as p;
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

class ChannelSelectionScreen extends ConsumerStatefulWidget {
  const ChannelSelectionScreen({super.key});

  @override
  ConsumerState createState() => _ChannelSelectionScreenState();
}

class _ChannelSelectionScreenState
    extends ConsumerState<ChannelSelectionScreen> {
  int? _channelId;
  bool _isUploading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.channelSelection)),
      floatingActionButton: AsyncValueWidget(
        value: ref.watch(currentConnectedAccountProvider),
        dataBuilder: (account) {
          return FloatingActionButton.extended(
            onPressed: _channelId == null || _isUploading
                ? null
                : () async {
                    setState(() => _isUploading = true);
                    try {
                      final file = ref.read(currentVideoFileToUploadProvider);
                      if (file != null) {
                        final fileName = file.path.split('/').last;
                        final name = p.basenameWithoutExtension(fileName);
                        final uploadId = await ref
                            .read(videoManageServiceProvider)
                            .createUpload(
                              accountId: account.id!,
                              file: file,
                              filename: fileName,
                              name: name.length < 3 ? fileName : name,
                              channelId: _channelId!,
                            );
                        ref
                            .read(videoManageServiceProvider)
                            .startUpload(
                              uploadId: uploadId!,
                              accountId: account.id!,
                            );
                        if (context.mounted) {
                          GoRouter.of(context).pushReplacement(
                            '/creator/videos/create/publish/$uploadId',
                          );
                        }
                      }
                    } catch (e) {
                      if (context.mounted) {
                        CustomSnackbar.show(
                          context,
                          message: e.toString(),
                          isSuccess: false,
                        );
                      }
                      rethrow;
                    } finally {
                      if (mounted) {
                        setState(() => _isUploading = false);
                      }
                    }
                  },
            label: _isUploading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  )
                : Text(t(context)!.startUpload),
          );
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                t(context)!.selectAVideoChannel,
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            AsyncValueWidget(
              value: ref.watch(myUserProvider),
              dataBuilder: (user) {
                final channels = user?.videoChannels ?? [];
                if (channels.isEmpty) {
                  return SizedBox.shrink();
                }

                if (_channelId == null && channels.isNotEmpty) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) {
                      setState(() {
                        _channelId = channels.first.id;
                      });
                    }
                  });
                }

                return ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: channels
                      .map(
                        (c) => ListTile(
                          selected: _channelId == c.id,
                          selectedTileColor: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.1),
                          leading: AvatarBuilder(
                            host: c.host,
                            name: c.displayName,
                            size: 50,
                            borderRadius: 2,
                            actorImageList: c.avatars,
                          ),
                          title: Text(
                            c.displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                          subtitle: Text(
                            '@${c.name}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                          trailing: _channelId == c.id
                              ? Icon(
                                  LucideIcons.check,
                                  color: Theme.of(context).colorScheme.primary,
                                )
                              : null,
                          onTap: () {
                            setState(() => _channelId = c.id);
                          },
                        ),
                      )
                      .toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
