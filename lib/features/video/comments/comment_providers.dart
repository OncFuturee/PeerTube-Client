import 'package:peertube/features/video/comments/comment_datasource.dart';
import 'package:peertube/shared/shared.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'comment_providers.g.dart';

@riverpod
VideoCommentDatasource videoCommentDatasource(Ref ref) =>
    VideoCommentDatasource(
      network: ref.watch(networkServiceProvider),
      httpService: ref.watch(httpServiceProvider),
    );

@riverpod
Future<int> totalComments(Ref ref, String videoUuid) async {
  return ref
      .read(videoCommentDatasourceProvider)
      .getTotalNotDeletedComments(videoUuid);
}
