import 'package:peertube/features/video/chapters/chapter_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chapters_providers.g.dart';

@Riverpod(keepAlive: true)
class CurrentChapterList extends _$CurrentChapterList {
  @override
  List<Chapter> build() => [];

  void set(List<Chapter> value) => state = value;
  List<Chapter> update(List<Chapter> Function(List<Chapter> state) cb) =>
      state = cb(state);
}
