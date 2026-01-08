import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

int? getNextPageKey(PagingState<int, dynamic> state, int pageSize) {
  final keys = state.keys;
  final pages = state.pages;
  if (keys == null) return 1;

  if (pages != null && pages.last.length < pageSize) return null;

  return keys.last + 1;
}
