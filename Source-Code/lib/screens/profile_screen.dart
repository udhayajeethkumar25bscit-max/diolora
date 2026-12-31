import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../models/achievement_models.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import 'contribute_screen.dart';
import 'dashboard_screen.dart';
import 'dialect_detail_screen.dart';
import 'feedback_screen.dart';
import 'submit_word_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.bookmarks,
    required this.audio,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final BookmarkService bookmarks;
  final AudioPlaybackService audio;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: isDarkMode ? 'Light mode' : 'Dark mode',
            onPressed: onToggleTheme,
            icon: Icon(
              isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: bookmarks,
        builder: (context, _) {
          final achievements = buildAchievements(bookmarks);
          final unlocked = achievements.where((a) => a.unlocked).length;
          final favoriteDialects = dialectRegions
              .where((region) => bookmarks.isDialectFavorite(region.id))
              .toList(growable: false);
          final savedPhrases = allPhrases
              .where((phrase) => bookmarks.isSaved(phrase.id))
              .toList(growable: false);
          final learningHistory = bookmarks.completedActivities;
          final totalSaved = favoriteDialects.length + savedPhrases.length;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: scheme.primaryContainer,
                        foregroundColor: scheme.onPrimaryContainer,
                        child: const Icon(Icons.person_outline, size: 30),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dialora Explorer',
                              style: textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '$unlocked/${achievements.length} achievements • ${learningHistory.length} activities done',
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _ProfileStat(
                      label: 'Saved Items',
                      value: '$totalSaved',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ProfileStat(
                      label: 'History',
                      value: '${learningHistory.length}',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ProfileStat(
                      label: 'Contributed',
                      value:
                          '${bookmarks.contributionCount + bookmarks.wordContributionCount}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    'Saved Items',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Chip(
                    label: Text('$totalSaved saved'),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (totalSaved == 0)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'No saved dialects or phrases yet. Tap a heart or bookmark while exploring to see them here.',
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                )
              else ...[
                for (final region in favoriteDialects)
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      dense: true,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => DialectDetailScreen(
                              region: region,
                              bookmarks: bookmarks,
                              audio: audio,
                            ),
                          ),
                        );
                      },
                      leading: const Icon(
                        Icons.favorite,
                        color: Color(0xFFD32F2F),
                        size: 20,
                      ),
                      title: Text(
                        region.name,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text('${region.language} • ${region.state}'),
                      trailing: const Icon(Icons.chevron_right),
                    ),
                  ),
                for (final phrase in savedPhrases)
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      dense: true,
                      leading: Icon(
                        Icons.bookmark,
                        color: scheme.primary,
                        size: 20,
                      ),
                      title: Text(
                        phrase.expression,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        '${phrase.dialectName} • ${phrase.englishMeaning}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
              ],
              const SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    'Learning History',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Chip(
                    label: Text('${learningHistory.length} records'),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (learningHistory.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Complete a daily lesson, quiz, matching game, or contribution to build your learning history.',
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                )
              else
                for (final entry in learningHistory)
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      dense: true,
                      leading: Icon(
                        Icons.history_edu_outlined,
                        color: scheme.primary,
                        size: 20,
                      ),
                      title: Text(
                        entry,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
              const SizedBox(height: 20),
              Text(
                'Your Workspace',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => LearningDashboardScreen(
                          bookmarks: bookmarks,
                          audio: audio,
                        ),
                      ),
                    );
                  },
                  leading: const Icon(Icons.dashboard_outlined),
                  title: const Text(
                    'Learning Dashboard & Achievements',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text('Track milestones and dialect progress'),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ContributeDialectScreen(
                          bookmarks: bookmarks,
                        ),
                      ),
                    );
                  },
                  leading: const Icon(Icons.add_comment_outlined),
                  title: const Text(
                    'Contribute a Dialect',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle:
                      const Text('Submit dialect info, history, and meaning'),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SubmitWordScreen(
                          bookmarks: bookmarks,
                          audio: audio,
                        ),
                      ),
                    );
                  },
                  leading: const Icon(Icons.mic_none_outlined),
                  title: const Text(
                    'Submit Word & Audio',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle:
                      const Text('Share words, meanings, and audio clips'),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => FeedbackScreen(
                          bookmarks: bookmarks,
                        ),
                      ),
                    );
                  },
                  leading: const Icon(Icons.flag_outlined),
                  title: const Text(
                    'Feedback & Report Issue',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle:
                      const Text('Report incorrect meanings or share ideas'),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: SwitchListTile(
                  secondary: Icon(
                    isDarkMode
                        ? Icons.dark_mode_outlined
                        : Icons.light_mode_outlined,
                  ),
                  title: const Text(
                    'Dark Mode',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    isDarkMode ? 'Warm Espresso theme' : 'Warm Parchment theme',
                  ),
                  value: isDarkMode,
                  onChanged: (_) => onToggleTheme(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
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
