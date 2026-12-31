import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../services/bookmark_service.dart';

class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.current,
    required this.target,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final int current;
  final int target;

  bool get unlocked => current >= target;

  double get progress =>
      target <= 0 ? 0.0 : (current / target).clamp(0.0, 1.0);
}

List<Achievement> buildAchievements(BookmarkService bookmarks) {
  final exploredDialectIds = <String>{
    ...bookmarks.favoriteDialectIds,
    for (final phrase in allPhrases)
      if (bookmarks.isSaved(phrase.id)) phrase.regionId,
  };

  return <Achievement>[
    Achievement(
      id: 'first-favorite',
      title: 'First Favorite',
      description: 'Favorite your first regional dialect.',
      icon: Icons.favorite_outline,
      current: bookmarks.favoriteDialectCount,
      target: 1,
    ),
    Achievement(
      id: 'dialect-collector',
      title: 'Dialect Collector',
      description: 'Save 3 different dialects to favorites.',
      icon: Icons.collections_bookmark_outlined,
      current: bookmarks.favoriteDialectCount,
      target: 3,
    ),
    Achievement(
      id: 'phrase-keeper',
      title: 'Phrase Keeper',
      description: 'Bookmark 3 useful dialect phrases.',
      icon: Icons.bookmark_outline,
      current: bookmarks.count,
      target: 3,
    ),
    Achievement(
      id: 'active-learner',
      title: 'Active Learner',
      description: 'Complete your first lesson, quiz, or game.',
      icon: Icons.bolt_outlined,
      current: bookmarks.completedActivityCount,
      target: 1,
    ),
    Achievement(
      id: 'dedicated-student',
      title: 'Dedicated Student',
      description: 'Complete 5 learning activities.',
      icon: Icons.workspace_premium_outlined,
      current: bookmarks.completedActivityCount,
      target: 5,
    ),
    Achievement(
      id: 'polyglot-explorer',
      title: 'Polyglot Explorer',
      description: 'Interact with all 6 regional dialects.',
      icon: Icons.public_outlined,
      current: exploredDialectIds.length,
      target: dialectRegions.length,
    ),
  ];
}
