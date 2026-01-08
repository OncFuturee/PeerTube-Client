import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/routes/library/library_screen.dart';
import 'package:peertube/shared/shared.dart';

class PlaylistEditorScreen extends ConsumerStatefulWidget {
  final String? playlistUuid;

  const PlaylistEditorScreen({super.key, this.playlistUuid});

  @override
  ConsumerState<PlaylistEditorScreen> createState() =>
      _PlaylistEditorScreenState();
}

class _PlaylistEditorScreenState extends ConsumerState<PlaylistEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  PlaylistPrivacy _privacy = PlaylistPrivacy.private;
  Playlist? _playlist;
  bool _isLoading = true;
  List<VideoChannelDetails> _channels = [];
  int? _selectedChannelId;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _descriptionController = TextEditingController();

    _fetchUser();
    if (widget.playlistUuid != null) {
      _fetchPlaylist();
    } else {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _fetchUser() async {
    final user = await ref.read(myUserProvider.future);
    setState(() {
      _channels = user!.videoChannels;
    });
  }

  Future<void> _fetchPlaylist() async {
    try {
      _playlist = await ref
          .read(playlistDatasourceProvider)
          .fetchPlaylist(widget.playlistUuid!);

      setState(() {
        _nameController.text = _playlist?.displayName ?? '';
        _descriptionController.text = _playlist?.description ?? '';
        _privacy = _playlist?.privacy.id ?? PlaylistPrivacy.public;
        _selectedChannelId = _playlist?.videoChannel?.id ?? _selectedChannelId;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(t(context)!.errorWhileLoadingPlaylist)),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _savePlaylist() async {
    if (!_formKey.currentState!.validate()) return;

    if ((_privacy == PlaylistPrivacy.public ||
            _privacy == PlaylistPrivacy.unlisted) &&
        _selectedChannelId == null) {
      CustomSnackbar.show(
        context,
        message: t(
          context,
        )!.cannotSetPublicOrUnlistedAPlaylistThatIsNotAssignedToAChannel,
        isSuccess: false,
      );
      return;
    }

    if (_playlist != null) {
      await ref
          .read(playlistDatasourceProvider)
          .updatePlaylist(
            playlistId: _playlist!.id,
            displayName: _nameController.text,
            privacy: _privacy,
            description: _descriptionController.text,
            videoChannelId: _selectedChannelId,
          );
    } else {
      await ref
          .read(playlistDatasourceProvider)
          .createPlaylist(
            displayName: _nameController.text,
            privacy: _privacy,
            description: _descriptionController.text,
            videoChannelId: _selectedChannelId,
          );
    }

    if (mounted) {
      ref.read(libraryScreenKeyProvider.notifier).state = UniqueKey();
      Navigator.pop(context);
    }
  }

  void _showPrivacyDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(t(context)!.privacy),
          content: RadioGroup(
            groupValue: _privacy,
            onChanged: (newValue) {
              setState(() => _privacy = newValue!);
              Navigator.pop(context);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: PlaylistPrivacy.values.map((privacy) {
                return RadioListTile<PlaylistPrivacy>(
                  title: Text(privacy.toString().split('.').last),
                  value: privacy,
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  void _showChannelDialog() async {
    final account = await ref.read(currentConnectedAccountProvider.future);
    if (context.mounted) {
      showDialog(
        // ignore: use_build_context_synchronously
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(t(context)!.videoChannel),
            content: RadioGroup(
              groupValue: _selectedChannelId,
              onChanged: (newValue) {
                setState(() => _selectedChannelId = newValue);
                Navigator.pop(context);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: _channels.map((channel) {
                  return RadioListTile(
                    title: Row(
                      children: [
                        ...[
                          AvatarBuilder(
                            host: account.host,
                            name: channel.displayName,
                            actorImageList: channel.avatars,
                            size: 25.0,
                            isDark: true,
                            borderWidth: 1.0,
                            borderRadius: 4.0,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            channel.displayName,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ],
                    ),
                    value: channel.id,
                  );
                }).toList(),
              ),
            ),
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _playlist == null
              ? t(context)!.createAPlaylist
              : t(context)!.updatePlaylist,
        ),
        actions: [
          IconButton(icon: const Icon(Icons.check), onPressed: _savePlaylist),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextFormField(
                      controller: _nameController,
                      labelText: t(context)!.displayName,
                      isRequired: true,
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      controller: _descriptionController,
                      labelText: t(context)!.description,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 16),
                    ListTile(
                      title: Text(t(context)!.privacy),
                      subtitle: Text(_privacy.toString().split('.').last),
                      trailing: const Icon(Icons.arrow_drop_down),
                      onTap: _showPrivacyDialog,
                    ),
                    const SizedBox(height: 16),
                    if (_channels.isNotEmpty)
                      ListTile(
                        title: Text(t(context)!.videoChannel),
                        subtitle: Text(
                          _selectedChannelId == null
                              ? t(context)!.noneChannel
                              : _channels
                                    .firstWhere(
                                      (channel) =>
                                          channel.id == _selectedChannelId,
                                      orElse: () => _channels.first,
                                    )
                                    .displayName,
                        ),
                        trailing: const Icon(Icons.arrow_drop_down),
                        onTap: _showChannelDialog,
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}
