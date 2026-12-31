import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../models/dialect_models.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import '../widgets/learn_today_card.dart';
import 'contribute_screen.dart';
import 'dashboard_screen.dart';
import 'dialect_detail_screen.dart';
import 'matching_game_screen.dart';
import 'quiz_screen.dart';
import 'region_map_screen.dart';
import 'submit_word_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.bookmarks,
    required this.audio,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onExploreTap,
  });

  final BookmarkService bookmarks;
  final AudioPlaybackService audio;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onExploreTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _lessonCompleted = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<DialectRegion> get _matchingDialects {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return const <DialectRegion>[];
    return dialectRegions.where((region) {
      return region.name.toLowerCase().contains(q) ||
          region.language.toLowerCase().contains(q) ||
          region.region.toLowerCase().contains(q) ||
          region.highlightWord.toLowerCase().contains(q) ||
          region.phrases.any(
            (p) =>
                p.expression.toLowerCase().contains(q) ||
                p.englishMeaning.toLowerCase().contains(q),
          );
    }).toList(growable: false);
  }

  void _openDialect(DialectRegion region) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DialectDetailScreen(
          region: region,
          bookmarks: widget.bookmarks,
          audio: widget.audio,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final spotlight = dialectRegions.first;
    final dayIndex = DateTime.now().day % dialectRegions.length;
    final todayRegion = dialectRegions[dayIndex];
    final todayPhrase = todayRegion.phrases.first;
    final matches = _matchingDialects;
    final isSearching = _query.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dialora',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Learning Dashboard',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => LearningDashboardScreen(
                    bookmarks: widget.bookmarks,
                    audio: widget.audio,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.dashboard_outlined),
          ),
          IconButton(
            tooltip: widget.isDarkMode ? 'Light mode' : 'Dark mode',
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge([widget.bookmarks, widget.audio]),
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              Text(
                'Discover the voices behind every region',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Search dialects, local words, and regional phrases offline.',
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search dialects by name, region, or language...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: isSearching
                      ? IconButton(
                          tooltip: 'Clear search',
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                          icon: const Icon(Icons.close),
                        )
                      : null,
                  filled: true,
                  fillColor: scheme.surfaceContainerLow,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
              const SizedBox(height: 20),
              if (isSearching) ...[
                Text(
                  '${matches.length} ${matches.length == 1 ? 'result' : 'results'} for "${_query.trim()}"',
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                if (matches.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off_outlined,
                            size: 40,
                            color: scheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No dialects found',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Try searching for "Tamil", "Dakhni", "Scots", or a phrase.',
                            textAlign: TextAlign.center,
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  for (final region in matches)
                    Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        onTap: () => _openDialect(region),
                        leading: CircleAvatar(
                          backgroundColor:
                              region.accentColor.withValues(alpha: 0.14),
                          foregroundColor: region.accentColor,
                          child: Text(
                            region.name.substring(0, 1),
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                        title: Text(
                          region.name,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text('${region.language} • ${region.region}'),
                        trailing: const Icon(Icons.chevron_right),
                      ),
                    ),
              ] else ...[
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        label: 'Dialects',
                        value: '${dialectRegions.length}',
                        icon: Icons.public_outlined,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatCard(
                        label: 'Phrases',
                        value: '${allPhrases.length}',
                        icon: Icons.forum_outlined,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatCard(
                        label: 'Saved',
                        value: '${widget.bookmarks.count}',
                        icon: Icons.bookmark_outline,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                LearnTodayCard(
                  region: todayRegion,
                  phrase: todayPhrase,
                  audio: widget.audio,
                  isCompleted: _lessonCompleted,
                  onToggleComplete: () {
                    final next = !_lessonCompleted;
                    setState(() => _lessonCompleted = next);
                    if (next) {
                      widget.bookmarks.recordActivity(
                        'Learn Today • ${todayRegion.name}',
                      );
                    }
                  },
                  onOpenLesson: () => _openDialect(todayRegion),
                ),
                const SizedBox(height: 12),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => QuizScreen(
                            audio: widget.audio,
                            bookmarks: widget.bookmarks,
                          ),
                        ),
                      );
                    },
                    leading: CircleAvatar(
                      backgroundColor: scheme.primaryContainer,
                      foregroundColor: scheme.onPrimaryContainer,
                      child: const Icon(Icons.quiz_outlined),
                    ),
                    title: const Text(
                      'Dialect Word Quiz',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Test your knowledge with 5 quick questions',
                    ),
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
                          builder: (_) => MatchingGameScreen(
                            bookmarks: widget.bookmarks,
                          ),
                        ),
                      );
                    },
                    leading: CircleAvatar(
                      backgroundColor: scheme.secondaryContainer,
                      foregroundColor: scheme.onSecondaryContainer,
                      child: const Icon(Icons.extension_outlined),
                    ),
                    title: const Text(
                      'Word Matching Game',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Match dialect words with their meanings',
                    ),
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
                            bookmarks: widget.bookmarks,
                          ),
                        ),
                      );
                    },
                    leading: CircleAvatar(
                      backgroundColor: scheme.tertiaryContainer,
                      foregroundColor: scheme.onTertiaryContainer,
                      child: const Icon(Icons.add_comment_outlined),
                    ),
                    title: const Text(
                      'Contribute a Dialect',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Submit local dialects, words, and meanings',
                    ),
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
                            bookmarks: widget.bookmarks,
                            audio: widget.audio,
                          ),
                        ),
                      );
                    },
                    leading: CircleAvatar(
                      backgroundColor: scheme.primaryContainer,
                      foregroundColor: scheme.onPrimaryContainer,
                      child: const Icon(Icons.mic_none_outlined),
                    ),
                    title: const Text(
                      'Submit Word & Audio',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Share a dialect word, meaning, and audio clip',
                    ),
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
                          builder: (_) => RegionMapScreen(
                            bookmarks: widget.bookmarks,
                            audio: widget.audio,
                          ),
                        ),
                      );
                    },
                    leading: CircleAvatar(
                      backgroundColor: scheme.secondaryContainer,
                      foregroundColor: scheme.onSecondaryContainer,
                      child: const Icon(Icons.map_outlined),
                    ),
                    title: const Text(
                      'Dialect Region Maps',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: const Text(
                      'Locate dialect areas and coordinates on the map',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: spotlight.accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: spotlight.accentColor.withValues(alpha: 0.24),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SPOTLIGHT DIALECT',
                        style: textTheme.labelSmall?.copyWith(
                          color: spotlight.accentColor,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        spotlight.name,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        spotlight.region,
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        spotlight.description,
                        style: textTheme.bodyMedium?.copyWith(height: 1.4),
                      ),
                      const SizedBox(height: 14),
                      FilledButton.icon(
                        onPressed: () => _openDialect(spotlight),
                        icon: const Icon(Icons.arrow_forward),
                        label: Text('Explore ${spotlight.name}'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Text(
                      'Popular Dialects',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: widget.onExploreTap,
                      child: const Text('See all'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final region in dialectRegions)
                      ActionChip(
                        avatar: CircleAvatar(
                          backgroundColor:
                              region.accentColor.withValues(alpha: 0.16),
                          child: Text(
                            region.name.substring(0, 1),
                            style: TextStyle(
                              fontSize: 11,
                              color: region.accentColor,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        label: Text(region.name),
                        onPressed: () => _openDialect(region),
                      ),
                  ],
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        child: Column(
          children: [
            Icon(icon, size: 20, color: scheme.primary),
            const SizedBox(height: 6),
            Text(
              value,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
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
