import 'package:peertube/shared/shared.dart';

extension UploadNotifications on NotificationService {
  Future<void> showUploadProgress({
    required String uploadId,
    required String fileName,
    required int progress,
    required int maxProgress,
  }) async {
    await showProgress(
      id: uploadId,
      title: 'Uploading video',
      body: fileName,
      progress: progress,
      maxProgress: maxProgress,
      channel: NotificationChannelType.upload,
    );
  }

  Future<void> showUploadComplete({
    required String uploadId,
    required String fileName,
  }) async {
    await showSuccess(
      id: uploadId,
      title: 'Upload complete',
      body: fileName,
      channel: NotificationChannelType.upload,
    );
  }

  Future<void> showUploadFailed({
    required String uploadId,
    required String fileName,
    String? error,
  }) async {
    await showError(
      id: uploadId,
      title: 'Upload failed',
      body: error != null ? '$fileName - $error' : fileName,
      channel: NotificationChannelType.upload,
    );
  }
}
