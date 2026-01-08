// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MyPlaylistState)
const myPlaylistStateProvider = MyPlaylistStateProvider._();

final class MyPlaylistStateProvider
    extends $NotifierProvider<MyPlaylistState, PlaylistState> {
  const MyPlaylistStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myPlaylistStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myPlaylistStateHash();

  @$internal
  @override
  MyPlaylistState create() => MyPlaylistState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlaylistState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlaylistState>(value),
    );
  }
}

String _$myPlaylistStateHash() => r'd3b940bef9b28a6006a61992ded6e37f436816d3';

abstract class _$MyPlaylistState extends $Notifier<PlaylistState> {
  PlaylistState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<PlaylistState, PlaylistState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PlaylistState, PlaylistState>,
              PlaylistState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(playlistDatasource)
const playlistDatasourceProvider = PlaylistDatasourceProvider._();

final class PlaylistDatasourceProvider
    extends
        $FunctionalProvider<
          PlaylistDatasource,
          PlaylistDatasource,
          PlaylistDatasource
        >
    with $Provider<PlaylistDatasource> {
  const PlaylistDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playlistDatasourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playlistDatasourceHash();

  @$internal
  @override
  $ProviderElement<PlaylistDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PlaylistDatasource create(Ref ref) {
    return playlistDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlaylistDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlaylistDatasource>(value),
    );
  }
}

String _$playlistDatasourceHash() =>
    r'ef4c205e29bc74225aecf26f3f5ec505f32caa46';
