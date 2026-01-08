class FileTooLargeException implements Exception {
  final String message;

  FileTooLargeException([
    this.message = 'The file size exceeds the allowed limit.',
  ]);

  @override
  String toString() => 'FileTooLargeException: $message';
}

class UploadInProgressException implements Exception {
  final String message;

  UploadInProgressException([
    this.message =
        'There is at least one upload in progress on the current account. You cannot switch accounts until all uploads have been completed, paused or cancelled.',
  ]);

  @override
  String toString() => 'UploadInProgressException: $message';
}
