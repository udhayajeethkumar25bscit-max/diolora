import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../models/achievement_models.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import 'matching_game_screen.dart';
import 'quiz_screen.dart';

class LearningDashboardScreen extends StatelessWidget {
  const LearningDashboardScreen({
    super.key,
    required this.bookmarks,
    required this.audio,
  });

  final BookmarkService bookmarks;
  final AudioPlaybackService audio;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final totalDialects = dialectRegions.length;
    final totalPhrases = allPhrases.length;
    final totalWords = dialectRegions.fold<int>(
      0,
      (sum, region) => sum + region.sampleWords.length,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Learning Dashboard',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListenableBuilder(
        listenable: bookmarks,
        builder: (context, _) {
          final favDialects = bookmarks.favoriteDialectCount;
          final savedPhrases = bookmarks.count;
          final achievements = buildAchievements(bookmarks);
          final unlockedCount = achievements.where((a) => a.unlocked).length;
          final overallRatio = totalDialects + totalPhrases == 0
              ? 0.0
              : (favDialects + savedPhrases) / (totalDialects + totalPhrases);
          final overallPercent = (overallRatio * 100).round();

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PERSONAL PROGRESS',
                      style: textTheme.labelSmall?.copyWith(
                        color: scheme.onPrimaryContainer,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '$overallPercent%',
                          style: textTheme.displaySmall?.copyWith(
                            color: scheme.onPrimaryContainer,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            'collection saved',
                            style: textTheme.bodyMedium?.copyWith(
                              color: scheme.onPrimaryContainer
                                  .withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: overallRatio.clamp(0.0, 1.0),
                        minHeight: 8,
                        backgroundColor:
                            scheme.onPrimaryContainer.withValues(alpha: 0.16),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          scheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.favorite_outline,
                      label: 'Favorite Dialects',
                      value: '$favDialects / $totalDialects',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.bookmark_outline,
                      label: 'Saved Phrases',
                      value: '$savedPhrases / $totalPhrases',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.translate_outlined,
                      label: 'Languages',
                      value:
                          '${dialectRegions.map((r) => r.language).toSet().length}',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.check_circle_outline,
                      label: 'Activities Done',
                      value: '${bookmarks.completedActivityCount}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.menu_book_outlined,
                      label: 'Sample Words',
                      value: '$totalWords',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MetricCard(
                      icon: Icons.public_outlined,
                      label: 'Total Dialects',
                      value: '$totalDialects',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    'Achievements',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Chip(
                    avatar: const Icon(Icons.emoji_events_outlined, size: 16),
                    label: Text('$unlockedCount / ${achievements.length} unlocked'),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              for (final achievement in achievements)
                Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: achievement.unlocked
                                  ? const Color(0xFFE6F4EA)
                                  : scheme.surfaceContainerHigh,
                              foregroundColor: achievement.unlocked
                                  ? const Color(0xFF2E7D32)
                                  : scheme.onSurfaceVariant,
                              child: Icon(
                                achievement.unlocked
                                    ? Icons.check_circle
                                    : achievement.icon,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    achievement.title,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    achievement.description,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '${achievement.current.clamp(0, achievement.target)}/${achievement.target}',
                              style: textTheme.labelMedium?.copyWith(
                                color: achievement.unlocked
                                    ? const Color(0xFF2E7D32)
                                    : scheme.onSurfaceVariant,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: achievement.progress,
                            minHeight: 6,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              achievement.unlocked
                                  ? const Color(0xFF2E7D32)
                                  : scheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Text(
                'Progress by Dialect',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              for (final region in dialectRegions)
                Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                region.name,
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            if (bookmarks.isDialectFavorite(region.id))
                              const Icon(
                                Icons.favorite,
                                size: 18,
                                color: Color(0xFFD32F2F),
                              ),
                            const SizedBox(width: 6),
                            Text(
                              '${region.phrases.where((p) => bookmarks.isSaved(p.id)).length}/${region.phrases.length} phrases',
                              style: textTheme.labelSmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: region.phrases.isEmpty
                                ? 0
                                : region.phrases
                                        .where((p) => bookmarks.isSaved(p.id))
                                        .length /
                                    region.phrases.length,
                            minHeight: 6,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              region.accentColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (bookmarks.completedActivities.isNotEmpty) ...[
                const SizedBox(height: 14),
                Text(
                  'Completed Activities (${bookmarks.completedActivityCount})',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                for (final activity in bookmarks.completedActivities.take(5))
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      dense: true,
                      leading: Icon(
                        Icons.check_circle,
                        color: scheme.primary,
                        size: 20,
                      ),
                      title: Text(
                        activity,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
              const SizedBox(height: 14),
              Text(
                'Practice Activities',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => QuizScreen(
                              audio: audio,
                              bookmarks: bookmarks,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.quiz_outlined),
                      label: const Text('Start Quiz'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => MatchingGameScreen(
                              bookmarks: bookmarks,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.extension_outlined),
                      label: const Text('Match Words'),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: scheme.primary),
            const SizedBox(height: 8),
            Text(
              value,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
