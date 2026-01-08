import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peertube/features/filters/filters.dart';
import 'package:peertube/shared/shared.dart';

class InterestsScreen extends ConsumerWidget {
  const InterestsScreen({super.key});

  void _onCategoryTapped(WidgetRef ref, String index) {
    ref.read(selectedCategoriesProvider.notifier).update((categories) {
      final set = categories.toSet();
      set.contains(index) ? set.remove(index) : set.add(index);
      return set.toList();
    });
    if (ref.read(filterByMyInterestsSwitchProvider)) {
      ref
          .read(platformFilterProvider(screen: 'explore').notifier)
          .applyInterests();
      ref
          .read(searchVideosFilterProvider(screen: 'explore').notifier)
          .applyInterests();
    }
  }

  void _onTagTapped(WidgetRef ref, String tag) {
    ref.read(selectedTagsProvider.notifier).update((tags) {
      final set = tags.toSet();
      set.contains(tag) ? set.remove(tag) : set.add(tag);
      return set.toList();
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var textTheme = Theme.of(context).textTheme;
    var colorScheme = Theme.of(context).colorScheme;

    final selectedCategories = ref.watch(selectedCategoriesProvider);
    final selectedTags = ref.watch(selectedTagsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.myInterests)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t(context)!.categories,
                    style: textTheme.displayMedium!.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8.0,
                    children: categoriesMap.keys.map((index) {
                      return FilterChip(
                        label: Text(getCategoryString(context, index)),
                        selected: selectedCategories.contains(index),
                        onSelected: (bool selected) {
                          _onCategoryTapped(ref, index);
                        },
                        showCheckmark: false,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),
                  if (tags.isNotEmpty)
                    Text(
                      t(context)!.tags,
                      style: textTheme.displayMedium!.copyWith(
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8.0,
                    children: tags.map((String tag) {
                      return FilterChip(
                        label: Text(tag),
                        selected: selectedTags.contains(tag),
                        onSelected: (bool selected) {
                          _onTagTapped(ref, tag);
                        },
                        showCheckmark: false,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
            Stack(
              children: [
                Positioned(
                  bottom: 16,
                  child: CustomElevatedButton(
                    onPressed: Navigator.of(context).pop,
                    child: Text(t(context)!.apply),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

const Map<String, String> categoriesMap = {
  '1': 'Music',
  '2': 'Films',
  '3': 'Vehicles',
  '4': 'Art',
  '5': 'Sports',
  '6': 'Travels',
  '7': 'Gaming',
  '8': 'People',
  '9': 'Comedy',
  '10': 'Entertainment',
  '11': 'News & Politics',
  '12': 'How To',
  '13': 'Education',
  '14': 'Activism',
  '15': 'Science & Technology',
  '16': 'Animals',
  '17': 'Kids',
  '18': 'Food',
};

String getCategoryString(BuildContext context, String index) {
  switch (index) {
    case '1':
      return t(context)!.music;
    case '2':
      return t(context)!.films;
    case '3':
      return t(context)!.vehicles;
    case '4':
      return t(context)!.art;
    case '5':
      return t(context)!.sports;
    case '6':
      return t(context)!.travels;
    case '7':
      return t(context)!.gaming;
    case '8':
      return t(context)!.people;
    case '9':
      return t(context)!.comedy;
    case '10':
      return t(context)!.entertainment;
    case '11':
      return t(context)!.newsPolitics;
    case '12':
      return t(context)!.howTo;
    case '13':
      return t(context)!.education;
    case '14':
      return t(context)!.activism;
    case '15':
      return t(context)!.scienceTechnology;
    case '16':
      return t(context)!.animals;
    case '17':
      return t(context)!.kids;
    case '18':
      return t(context)!.food;
    default:
      return categoriesMap[index]!;
  }
}

const List<String> tags = [];
