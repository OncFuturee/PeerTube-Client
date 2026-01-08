// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_watch_later_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LocalWatchLaterPlaylist)
const localWatchLaterPlaylistProvider = LocalWatchLaterPlaylistProvider._();

final class LocalWatchLaterPlaylistProvider
    extends
        $AsyncNotifierProvider<
          LocalWatchLaterPlaylist,
          List<LocalWatchLaterPlaylistElementSQL>
        > {
  const LocalWatchLaterPlaylistProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localWatchLaterPlaylistProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localWatchLaterPlaylistHash();

  @$internal
  @override
  LocalWatchLaterPlaylist create() => LocalWatchLaterPlaylist();
}

String _$localWatchLaterPlaylistHash() =>
    r'4dbc2911c5528a39a3de677f34f275dcc0e50f43';

abstract class _$LocalWatchLaterPlaylist
    extends $AsyncNotifier<List<LocalWatchLaterPlaylistElementSQL>> {
  FutureOr<List<LocalWatchLaterPlaylistElementSQL>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<LocalWatchLaterPlaylistElementSQL>>,
              List<LocalWatchLaterPlaylistElementSQL>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<LocalWatchLaterPlaylistElementSQL>>,
                List<LocalWatchLaterPlaylistElementSQL>
              >,
              AsyncValue<List<LocalWatchLaterPlaylistElementSQL>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
