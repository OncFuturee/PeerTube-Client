// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_manage_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(videoManageDatasource)
const videoManageDatasourceProvider = VideoManageDatasourceProvider._();

final class VideoManageDatasourceProvider
    extends
        $FunctionalProvider<
          VideoManageDatasource,
          VideoManageDatasource,
          VideoManageDatasource
        >
    with $Provider<VideoManageDatasource> {
  const VideoManageDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoManageDatasourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoManageDatasourceHash();

  @$internal
  @override
  $ProviderElement<VideoManageDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VideoManageDatasource create(Ref ref) {
    return videoManageDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoManageDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoManageDatasource>(value),
    );
  }
}

String _$videoManageDatasourceHash() =>
    r'17e1e795eeb0fe392877f566f679be5b600e3066';

@ProviderFor(videoManageService)
const videoManageServiceProvider = VideoManageServiceProvider._();

final class VideoManageServiceProvider
    extends
        $FunctionalProvider<
          VideoManageService,
          VideoManageService,
          VideoManageService
        >
    with $Provider<VideoManageService> {
  const VideoManageServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoManageServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoManageServiceHash();

  @$internal
  @override
  $ProviderElement<VideoManageService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VideoManageService create(Ref ref) {
    return videoManageService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoManageService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoManageService>(value),
    );
  }
}

String _$videoManageServiceHash() =>
    r'1a423393ed81ef166dd7030d35a88242c1c8ba19';

@ProviderFor(VideoUploadCaptions)
const videoUploadCaptionsProvider = VideoUploadCaptionsFamily._();

final class VideoUploadCaptionsProvider
    extends $NotifierProvider<VideoUploadCaptions, Map<String, String?>?> {
  const VideoUploadCaptionsProvider._({
    required VideoUploadCaptionsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'videoUploadCaptionsProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$videoUploadCaptionsHash();

  @override
  String toString() {
    return r'videoUploadCaptionsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  VideoUploadCaptions create() => VideoUploadCaptions();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, String?>? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, String?>?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is VideoUploadCaptionsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$videoUploadCaptionsHash() =>
    r'1f486fd6ca92c9f8ab1c7b0142729157f22a3a77';

final class VideoUploadCaptionsFamily extends $Family
    with
        $ClassFamilyOverride<
          VideoUploadCaptions,
          Map<String, String?>?,
          Map<String, String?>?,
          Map<String, String?>?,
          String
        > {
  const VideoUploadCaptionsFamily._()
    : super(
        retry: null,
        name: r'videoUploadCaptionsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  VideoUploadCaptionsProvider call({required String uploadId}) =>
      VideoUploadCaptionsProvider._(argument: uploadId, from: this);

  @override
  String toString() => r'videoUploadCaptionsProvider';
}

abstract class _$VideoUploadCaptions extends $Notifier<Map<String, String?>?> {
  late final _$args = ref.$arg as String;
  String get uploadId => _$args;

  Map<String, String?>? build({required String uploadId});
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(uploadId: _$args);
    final ref = this.ref as $Ref<Map<String, String?>?, Map<String, String?>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<String, String?>?, Map<String, String?>?>,
              Map<String, String?>?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(streamUploadProgress)
const streamUploadProgressProvider = StreamUploadProgressFamily._();

final class StreamUploadProgressProvider
    extends $FunctionalProvider<AsyncValue<double>, double, Stream<double>>
    with $FutureModifier<double>, $StreamProvider<double> {
  const StreamUploadProgressProvider._({
    required StreamUploadProgressFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'streamUploadProgressProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$streamUploadProgressHash();

  @override
  String toString() {
    return r'streamUploadProgressProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<double> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<double> create(Ref ref) {
    final argument = this.argument as String;
    return streamUploadProgress(ref, uploadId: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is StreamUploadProgressProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$streamUploadProgressHash() =>
    r'ab5ae2ebf5787247e006212654b2c3d6565e2eac';

final class StreamUploadProgressFamily extends $Family
    with $FunctionalFamilyOverride<Stream<double>, String> {
  const StreamUploadProgressFamily._()
    : super(
        retry: null,
        name: r'streamUploadProgressProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  StreamUploadProgressProvider call({required String uploadId}) =>
      StreamUploadProgressProvider._(argument: uploadId, from: this);

  @override
  String toString() => r'streamUploadProgressProvider';
}

@ProviderFor(CurrentVideoFileToUpload)
const currentVideoFileToUploadProvider = CurrentVideoFileToUploadProvider._();

final class CurrentVideoFileToUploadProvider
    extends $NotifierProvider<CurrentVideoFileToUpload, File?> {
  const CurrentVideoFileToUploadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentVideoFileToUploadProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentVideoFileToUploadHash();

  @$internal
  @override
  CurrentVideoFileToUpload create() => CurrentVideoFileToUpload();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(File? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<File?>(value),
    );
  }
}

String _$currentVideoFileToUploadHash() =>
    r'a5a54f47afcf5a075856ed26153c5e2bb81642fc';

abstract class _$CurrentVideoFileToUpload extends $Notifier<File?> {
  File? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<File?, File?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<File?, File?>,
              File?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(uploads)
const uploadsProvider = UploadsFamily._();

final class UploadsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<VideoUpload>>,
          List<VideoUpload>,
          Stream<List<VideoUpload>>
        >
    with
        $FutureModifier<List<VideoUpload>>,
        $StreamProvider<List<VideoUpload>> {
  const UploadsProvider._({
    required UploadsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'uploadsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$uploadsHash();

  @override
  String toString() {
    return r'uploadsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<VideoUpload>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<VideoUpload>> create(Ref ref) {
    final argument = this.argument as int;
    return uploads(ref, accountId: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UploadsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$uploadsHash() => r'd66e11fe31259e5e1d6096f320e445511c826180';

final class UploadsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<VideoUpload>>, int> {
  const UploadsFamily._()
    : super(
        retry: null,
        name: r'uploadsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UploadsProvider call({required int accountId}) =>
      UploadsProvider._(argument: accountId, from: this);

  @override
  String toString() => r'uploadsProvider';
}
