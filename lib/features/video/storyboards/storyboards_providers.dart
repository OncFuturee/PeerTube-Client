import 'package:peertube/features/video/storyboards/storyboard_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'storyboards_providers.g.dart';

@Riverpod(keepAlive: true)
class CurrentStoryboard extends _$CurrentStoryboard {
  @override
  List<Storyboard> build() => [];

  void set(List<Storyboard> value) => state = value;
  List<Storyboard> update(
    List<Storyboard> Function(List<Storyboard> state) cb,
  ) => state = cb(state);
}
