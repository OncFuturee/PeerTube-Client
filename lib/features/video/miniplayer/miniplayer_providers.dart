import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'miniplayer_providers.g.dart';

enum MiniPlayerState { hidden, video, download }

@Riverpod(keepAlive: true)
class IsMiniPlayerVisible extends _$IsMiniPlayerVisible {
  @override
  MiniPlayerState build() => MiniPlayerState.hidden;

  @override
  set state(MiniPlayerState newState) => super.state = newState;

  MiniPlayerState update(MiniPlayerState Function(MiniPlayerState state) cb) =>
      state = cb(state);
}
