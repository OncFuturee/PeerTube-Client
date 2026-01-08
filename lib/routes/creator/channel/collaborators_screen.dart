import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/shared/shared.dart';

class CollaboratorsScreen extends ConsumerWidget {
  final String channelHandle;
  const CollaboratorsScreen({required this.channelHandle, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t(context)!.currentEditors),
        actions: const [AccountAction()],
      ),
      body: Column(
        children: [
          Expanded(child: CollaboratorsList(channelHandle: channelHandle)),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Theme.of(context).colorScheme.surfaceContainerLowest,
                ],
                stops: [0.0, 1.0],
              ),
            ),
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
            child: CustomElevatedButton(
              onPressed: null,
              child: GestureDetector(
                onTap: () {
                  showUnavailableFeatureDialog(context);
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Icon(LucideIcons.plus, size: 48),
                    ),
                    Text(t(context)!.newEditor),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
