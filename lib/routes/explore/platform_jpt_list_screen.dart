import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/shared/shared.dart';

class PlatformJPTListScreen extends ConsumerStatefulWidget {
  const PlatformJPTListScreen({super.key});

  @override
  ConsumerState<PlatformJPTListScreen> createState() =>
      _PlatformJPTListScreenState();
}

class _PlatformJPTListScreenState extends ConsumerState<PlatformJPTListScreen> {
  late TextEditingController _searchController;
  String _prevSearchText = '';
  late Debouncer _debouncer;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _debouncer = Debouncer(const Duration(milliseconds: 500));

    _searchController.addListener(() {
      if (_prevSearchText != _searchController.text) {
        _prevSearchText = _searchController.text;

        _debouncer(() {
          ref
              .read(platformFilterProvider(screen: 'addPlatform').notifier)
              .updateState(search: _searchController.text);
        });
      }
    });
  }

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t(context)!.peertubePlatforms),
        actions: [
          IconButton(
            onPressed: () =>
                GoRouter.of(context).push('/explore/platforms/add'),
            icon: Icon(
              LucideIcons.plusCircle,
              semanticLabel: t(context)!.addAPlatform,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: AsyncValueWidget(
          value: ref.watch(platformFilterProvider(screen: 'addPlatform')),
          dataBuilder: (params) {
            return Column(
              children: [
                CustomTextFormField(
                  controller: _searchController,
                  hintText: t(context)!.searchPeertubePlatforms,
                  searchTheme: true,
                  maxLines: 1,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: PlatformFilterChipsWidget(
                    params: params,
                    paramsNotifier: ref.watch(
                      platformFilterProvider(screen: 'addPlatform').notifier,
                    ),
                  ),
                ),
                Expanded(child: PlatformListView(params: params)),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.cancel();
    super.dispose();
  }
}
