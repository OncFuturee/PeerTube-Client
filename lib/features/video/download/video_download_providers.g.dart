// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_download_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(videoDownloadDataSource)
const videoDownloadDataSourceProvider = VideoDownloadDataSourceProvider._();

final class VideoDownloadDataSourceProvider
    extends
        $FunctionalProvider<
          VideoDownloadDatasource,
          VideoDownloadDatasource,
          VideoDownloadDatasource
        >
    with $Provider<VideoDownloadDatasource> {
  const VideoDownloadDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoDownloadDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoDownloadDataSourceHash();

  @$internal
  @override
  $ProviderElement<VideoDownloadDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VideoDownloadDatasource create(Ref ref) {
    return videoDownloadDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoDownloadDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoDownloadDatasource>(value),
    );
  }
}

String _$videoDownloadDataSourceHash() =>
    r'08393ac392b236c7582f21532d384300d6adb443';

@ProviderFor(videoDownloadService)
const videoDownloadServiceProvider = VideoDownloadServiceProvider._();

final class VideoDownloadServiceProvider
    extends
        $FunctionalProvider<
          VideoDownloadService,
          VideoDownloadService,
          VideoDownloadService
        >
    with $Provider<VideoDownloadService> {
  const VideoDownloadServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoDownloadServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoDownloadServiceHash();

  @$internal
  @override
  $ProviderElement<VideoDownloadService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  VideoDownloadService create(Ref ref) {
    return videoDownloadService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VideoDownloadService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VideoDownloadService>(value),
    );
  }
}

String _$videoDownloadServiceHash() =>
    r'b689b07810fd4d7a07bdca20c4d1b1fb0564f3fc';

@ProviderFor(DownloadEntryById)
const downloadEntryByIdProvider = DownloadEntryByIdFamily._();

final class DownloadEntryByIdProvider
    extends $AsyncNotifierProvider<DownloadEntryById, DownloadEntry?> {
  const DownloadEntryByIdProvider._({
    required DownloadEntryByIdFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'downloadEntryByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$downloadEntryByIdHash();

  @override
  String toString() {
    return r'downloadEntryByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DownloadEntryById create() => DownloadEntryById();

  @override
  bool operator ==(Object other) {
    return other is DownloadEntryByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$downloadEntryByIdHash() => r'62b88a61df1e6a3b794c229e54d5677ff3686b8f';

final class DownloadEntryByIdFamily extends $Family
    with
        $ClassFamilyOverride<
          DownloadEntryById,
          AsyncValue<DownloadEntry?>,
          DownloadEntry?,
          FutureOr<DownloadEntry?>,
          int
        > {
  const DownloadEntryByIdFamily._()
    : super(
        retry: null,
        name: r'downloadEntryByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DownloadEntryByIdProvider call(int id) =>
      DownloadEntryByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'downloadEntryByIdProvider';
}

abstract class _$DownloadEntryById extends $AsyncNotifier<DownloadEntry?> {
  late final _$args = ref.$arg as int;
  int get id => _$args;

  FutureOr<DownloadEntry?> build(int id);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<AsyncValue<DownloadEntry?>, DownloadEntry?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DownloadEntry?>, DownloadEntry?>,
              AsyncValue<DownloadEntry?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(DownloadEntries)
const downloadEntriesProvider = DownloadEntriesProvider._();

final class DownloadEntriesProvider
    extends $NotifierProvider<DownloadEntries, Map<int, DownloadEntry>> {
  const DownloadEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'downloadEntriesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$downloadEntriesHash();

  @$internal
  @override
  DownloadEntries create() => DownloadEntries();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<int, DownloadEntry> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<int, DownloadEntry>>(value),
    );
  }
}

String _$downloadEntriesHash() => r'1ed17ac89f0ae97a56893e123f99d58a5cda9195';

abstract class _$DownloadEntries extends $Notifier<Map<int, DownloadEntry>> {
  Map<int, DownloadEntry> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<Map<int, DownloadEntry>, Map<int, DownloadEntry>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<int, DownloadEntry>, Map<int, DownloadEntry>>,
              Map<int, DownloadEntry>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(streamDownloadProgress)
const streamDownloadProgressProvider = StreamDownloadProgressFamily._();

final class StreamDownloadProgressProvider
    extends $FunctionalProvider<AsyncValue<double>, double, Stream<double>>
    with $FutureModifier<double>, $StreamProvider<double> {
  const StreamDownloadProgressProvider._({
    required StreamDownloadProgressFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'streamDownloadProgressProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$streamDownloadProgressHash();

  @override
  String toString() {
    return r'streamDownloadProgressProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<double> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<double> create(Ref ref) {
    final argument = this.argument as int;
    return streamDownloadProgress(ref, downloadId: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is StreamDownloadProgressProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$streamDownloadProgressHash() =>
    r'be6fce05f260075d86e17e390877045d7124bc34';

final class StreamDownloadProgressFamily extends $Family
    with $FunctionalFamilyOverride<Stream<double>, int> {
  const StreamDownloadProgressFamily._()
    : super(
        retry: null,
        name: r'streamDownloadProgressProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  StreamDownloadProgressProvider call({required int downloadId}) =>
      StreamDownloadProgressProvider._(argument: downloadId, from: this);

  @override
  String toString() => r'streamDownloadProgressProvider';
}

@ProviderFor(SelectedDownloadEntry)
const selectedDownloadEntryProvider = SelectedDownloadEntryProvider._();

final class SelectedDownloadEntryProvider
    extends $AsyncNotifierProvider<SelectedDownloadEntry, DownloadEntry> {
  const SelectedDownloadEntryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedDownloadEntryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedDownloadEntryHash();

  @$internal
  @override
  SelectedDownloadEntry create() => SelectedDownloadEntry();
}

String _$selectedDownloadEntryHash() =>
    r'8ad9a658de32ffa1c0aa1fb950a0b7b10b6e4987';

abstract class _$SelectedDownloadEntry extends $AsyncNotifier<DownloadEntry> {
  FutureOr<DownloadEntry> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<DownloadEntry>, DownloadEntry>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<DownloadEntry>, DownloadEntry>,
              AsyncValue<DownloadEntry>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
