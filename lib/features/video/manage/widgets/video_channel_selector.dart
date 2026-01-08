import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/user/user.dart';
import 'package:peertube/shared/shared.dart';

class VideoChannelSelector extends ConsumerWidget {
  final int? selectedChannelId;
  final Function(int) onChannelSelected;

  const VideoChannelSelector({
    required this.selectedChannelId,
    required this.onChannelSelected,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          t(context)!.videoChannel,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        AsyncValueWidget(
          value: ref.watch(myUserProvider),
          dataBuilder: (user) {
            final channels = user?.videoChannels ?? [];
            if (channels.isEmpty) {
              return const SizedBox.shrink();
            }

            final channel = channels.firstWhere(
              (c) => c.id == selectedChannelId,
              orElse: () => channels.first,
            );

            return ListTile(
              contentPadding: EdgeInsets.zero,
              leading: AvatarBuilder(
                host: channel.host,
                name: channel.displayName,
                size: 55,
                borderRadius: 2,
                actorImageList: channel.avatars,
              ),
              title: Text(channel.displayName),
              subtitle: Text('@${channel.name}'),
              trailing: const Icon(LucideIcons.chevronRight),
              onTap: () => _showChannelSelectionBottomSheet(context, channels),
            );
          },
        ),
      ],
    );
  }

  void _showChannelSelectionBottomSheet(
    BuildContext context,
    List<dynamic> channels,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) async {
            if (didPop) return;
            Navigator.pop(context);
          },
          child: DraggableScrollableSheet(
            initialChildSize: 0.5,
            minChildSize: 0.3,
            maxChildSize: 0.9,
            expand: false,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        controller: scrollController,
                        children: channels.map((c) {
                          final isSelected = c.id == selectedChannelId;
                          return ListTile(
                            selected: isSelected,
                            selectedTileColor: Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: 0.1),
                            leading: AvatarBuilder(
                              host: c.host,
                              name: c.displayName,
                              size: 55,
                              borderRadius: 2,
                              actorImageList: c.avatars,
                            ),
                            title: Text(c.displayName),
                            subtitle: Text('@${c.name}'),
                            trailing: isSelected
                                ? const Icon(Icons.check)
                                : null,
                            onTap: () {
                              onChannelSelected(c.id);
                              Navigator.of(context).pop();
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
