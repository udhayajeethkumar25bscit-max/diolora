import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import '../widgets/learn_today_card.dart';
import 'dialect_detail_screen.dart';
import 'matching_game_screen.dart';
import 'phrases_screen.dart';
import 'quiz_screen.dart';
import 'region_map_screen.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({
    super.key,
    required this.bookmarks,
    required this.audio,
  });

  final BookmarkService bookmarks;
  final AudioPlaybackService audio;

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  bool _lessonCompleted = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final dayIndex = DateTime.now().day % dialectRegions.length;
    final todayRegion = dialectRegions[dayIndex];
    final todayPhrase = todayRegion.phrases.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Learn',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge([widget.bookmarks, widget.audio]),
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              Text(
                'Practice regional dialects with daily lessons, quizzes, and games.',
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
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
                onOpenLesson: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => DialectDetailScreen(
                        region: todayRegion,
                        bookmarks: widget.bookmarks,
                        audio: widget.audio,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              Text(
                'Interactive Activities',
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
                  subtitle:
                      const Text('Test yourself with 5 quick questions'),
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
                  subtitle:
                      const Text('Match dialect words with their meanings'),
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
                        builder: (_) => PhrasesScreen(
                          bookmarks: widget.bookmarks,
                          audio: widget.audio,
                        ),
                      ),
                    );
                  },
                  leading: CircleAvatar(
                    backgroundColor: scheme.tertiaryContainer,
                    foregroundColor: scheme.onTertiaryContainer,
                    child: const Icon(Icons.forum_outlined),
                  ),
                  title: const Text(
                    'Phrase Library',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle:
                      const Text('Browse phrases by category with audio'),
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
                    backgroundColor: scheme.surfaceContainerHigh,
                    foregroundColor: scheme.primary,
                    child: const Icon(Icons.map_outlined),
                  ),
                  title: const Text(
                    'Region Maps',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text('Locate dialect areas offline'),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
