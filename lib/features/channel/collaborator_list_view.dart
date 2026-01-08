import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/channel/channel_providers.dart';
import 'package:peertube/features/channel/collaborator_model.dart';
import 'package:peertube/shared/shared.dart';

class CollaboratorsList extends ConsumerStatefulWidget {
  final String channelHandle;

  const CollaboratorsList({super.key, required this.channelHandle});

  @override
  ConsumerState<CollaboratorsList> createState() => _CollaboratorsListState();
}

class _CollaboratorsListState extends ConsumerState<CollaboratorsList> {
  late Future<List<Collaborator>> _collaboratorsFuture;

  @override
  void initState() {
    super.initState();
    _collaboratorsFuture = ref
        .read(videoChannelDatasourceProvider)
        .fetchCollaborators(widget.channelHandle);
  }

  void _refreshList() {
    setState(() {
      _collaboratorsFuture = ref
          .read(videoChannelDatasourceProvider)
          .fetchCollaborators(widget.channelHandle);
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomFutureBuilder<List<Collaborator>>(
      future: _collaboratorsFuture,
      onData: (collaborators) {
        if (collaborators.isEmpty) {
          return Center(child: Text(t(context)!.noEditorsAtTheMoment));
        }

        return ListView.builder(
          itemCount: collaborators.length,
          itemBuilder: (context, index) {
            final collaborator = collaborators[index];
            return CollaboratorListTile(
              collaborator: collaborator,
              onDelete: () {
                showDialog<bool>(
                  context: context,
                  builder: (BuildContext context) {
                    return CustomAlertDialog(
                      title: t(context)!.removeCollaborator,
                      textContent:
                          collaborator.state ==
                              VideoChannelCollaboratorState.pending
                          ? t(context)!.confirmColabDeletionPending(
                              collaborator.account.displayName,
                            )
                          : t(context)!.confirmColabDeletionPending(
                              collaborator.account.displayName,
                            ),
                      onConfirm: () async => await ref
                          .read(videoChannelDatasourceProvider)
                          .deleteCollaborators(
                            channelHandle: widget.channelHandle,
                            collaboratorId: collaborator.id,
                          )
                          .then((_) {
                            _refreshList();
                          }),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}

class CollaboratorListTile extends StatelessWidget {
  final Collaborator collaborator;
  final VoidCallback? onDelete;

  const CollaboratorListTile({
    super.key,
    required this.collaborator,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final account = collaborator.account;
    final displayName = account.displayName;
    final accountHandle = '@${account.name}@${account.host}';

    return Card(
      child: ListTile(
        leading: AvatarBuilder(
          host: account.host,
          name: account.displayName,
          size: 50,
          borderRadius: 50,
          actorImageList: account.avatars,
        ),
        title: Text(displayName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(accountHandle, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 4.0,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.onSecondary,
                ),

                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                collaborator.state == VideoChannelCollaboratorState.pending
                    ? t(context)!.invitationSent
                    : t(context)!.editor,
              ),
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          color: Theme.of(context).colorScheme.error,
          onPressed: onDelete,
        ),
      ),
    );
  }
}
