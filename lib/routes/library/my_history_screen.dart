import 'dart:async';

import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';

class MyHistoryScreen extends ConsumerStatefulWidget {
  const MyHistoryScreen({super.key});

  @override
  ConsumerState<MyHistoryScreen> createState() => _MyHistoryScreenState();
}

class _MyHistoryScreenState extends ConsumerState<MyHistoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _refreshCounter = 0;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {});
    });
  }

  Future<List<Video>> fetchPage(int pageKey, int pageSize) async {
    final historyParams = HistoryParams(
      count: pageSize,
      start: pageKey,
      search: _searchController.text.trim().isEmpty
          ? null
          : _searchController.text.trim(),
    );

    return await ref
        .read(historyDatasourceProvider)
        .fetchHistory(commonParams: historyParams);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t(context)!.history),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => showDialog<bool>(
              context: context,
              builder: (BuildContext context) {
                return CustomAlertDialog(
                  title: t(context)!.deleteAll,
                  textContent: t(context)!.deleteAllConfirmation,
                  onConfirm: () async {
                    await ref.read(historyDatasourceProvider).clearHistory();
                    _searchController.clear();
                    setState(() {
                      _refreshCounter++;
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomTextFormField(
              controller: _searchController,
              labelText: t(context)!.search,
              searchTheme: true,
            ),
          ),
          Expanded(
            child: HistoryListView(
              key: ValueKey('${_searchController.text}_$_refreshCounter'),
              fetchPage: fetchPage,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
