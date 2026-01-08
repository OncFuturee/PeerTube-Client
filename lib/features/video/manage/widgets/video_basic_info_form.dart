import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/video/manage/widgets/manage_form_widgets.dart';
import 'package:peertube/features/video/manage/widgets/video_channel_selector.dart';

class VideoBasicInfoForm extends ConsumerWidget {
  final int? selectedChannelId;
  final Function(int) onChannelSelected;
  final TextEditingController titleController;
  final TextEditingController descriptionController;

  const VideoBasicInfoForm({
    required this.selectedChannelId,
    required this.onChannelSelected,
    required this.titleController,
    required this.descriptionController,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        VideoChannelSelector(
          selectedChannelId: selectedChannelId,
          onChannelSelected: onChannelSelected,
        ),
        const SizedBox(height: 8),
        VideoTitleDescriptionFields(
          titleController: titleController,
          descriptionController: descriptionController,
        ),
      ],
    );
  }
}
