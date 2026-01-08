import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:peertube/features/platform/joinpeertube/joinpeertube_models.dart';
import 'package:peertube/features/platform/joinpeertube/joinpeertube_providers.dart';
import 'package:peertube/features/platform/platform_miniature.dart';
import 'package:peertube/shared/shared.dart';
import 'package:shimmer/shimmer.dart';

class PlatformJPTListHorizontal extends ConsumerWidget {
  final StateProvider? counterProvider;

  const PlatformJPTListHorizontal({this.counterProvider, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final platformDatasource = ref.watch(joinpeertubeDatasourceProvider);
    return FutureBuilder<List<PlatformJPT>>(
      future: ref
          .watch(platformFilterProvider(screen: 'explore').future)
          .then(
            (params) =>
                platformDatasource.listPlatforms(params.copyWith(count: 5)),
          ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          final colorScheme = Theme.of(context).colorScheme;
          final baseColor = colorScheme.surfaceContainerHighest;
          final highlightColor = colorScheme.secondaryContainer;

          return SizedBox(
            height: 208,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: (context, index) {
                return Shimmer.fromColors(
                  baseColor: baseColor,
                  highlightColor: highlightColor,
                  child: Container(
                    margin: const EdgeInsets.only(right: 16.0),
                    width: 220,
                    height: 208,
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(6.0),
                    ),
                  ),
                );
              },
            ),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(t(context)!.error(snapshot.error.toString())),
          );
        }

        final platforms = snapshot.data ?? [];

        if (counterProvider != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref.read(counterProvider!.notifier).state = platforms.length;
          });
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: platforms.map((item) {
                return PlatformMiniature(platformJPT: item);
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}

class PlatformFilterChipsWidget extends ConsumerWidget {
  final PlatformParams params;
  final PlatformFilter paramsNotifier;

  const PlatformFilterChipsWidget({
    required this.params,
    required this.paramsNotifier,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: FilterChip(
                  showCheckmark: false,
                  label: Text(
                    getPlatformSortCriteriaString(
                      context,
                      PlatformSortCriteria.totalUsersDesc,
                    ),
                  ),
                  selected: params.sort == PlatformSortCriteria.totalUsersDesc,
                  onSelected: (isSelected) {
                    paramsNotifier.updateState(
                      sort: PlatformSortCriteria.totalUsersDesc,
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: FilterChip(
                  showCheckmark: false,

                  label: Text(
                    getPlatformSortCriteriaString(
                      context,
                      PlatformSortCriteria.totalLocalVideosDesc,
                    ),
                  ),
                  selected:
                      params.sort == PlatformSortCriteria.totalLocalVideosDesc,
                  onSelected: (isSelected) {
                    paramsNotifier.updateState(
                      sort: PlatformSortCriteria.totalLocalVideosDesc,
                    );
                  },
                ),
              ),
              // const SizedBox(width: 8),
              // UnderlinedTextButton(
              //   onPressed: () {
              //     GoRouter.of(context).push('/explore/filters/contents');
              //   },
              //   text: 'More Filters',
              //   textStyle: Theme.of(context)
              //       .textTheme
              //       .displaySmall!
              //       .copyWith(color: Theme.of(context).colorScheme.onSecondary),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
