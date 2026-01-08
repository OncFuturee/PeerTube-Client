import 'package:peertube/features/video/captions/captions_datasource.dart';
import 'package:peertube/features/video/captions/captions_model.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'captions_providers.g.dart';

@Riverpod(keepAlive: true)
VideoCaptionsDatasource videoCaptionsDatasource(Ref ref) =>
    VideoCaptionsDatasource(
      network: ref.watch(networkServiceProvider),
      httpService: ref.watch(httpServiceProvider),
    );

@Riverpod(keepAlive: true)
class CurrentCaptionsList extends _$CurrentCaptionsList {
  @override
  List<Captions> build() => [];

  void set(List<Captions> value) => state = value;
  List<Captions> update(List<Captions> Function(List<Captions> state) cb) =>
      state = cb(state);
}

@Riverpod(keepAlive: true)
class CurrentCaptions extends _$CurrentCaptions {
  @override
  Captions? build() => null;

  void set(Captions? value) => state = value;
  Captions? update(Captions? Function(Captions? state) cb) => state = cb(state);
}
