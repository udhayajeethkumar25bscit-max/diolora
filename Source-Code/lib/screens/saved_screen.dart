import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import '../widgets/phrase_card.dart';
import 'dialect_detail_screen.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({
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

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Saved',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge([bookmarks, audio]),
        builder: (context, _) {
          final favoriteDialects = dialectRegions
              .where((region) => bookmarks.isDialectFavorite(region.id))
              .toList(growable: false);
          final savedPhrases = allPhrases
              .where((phrase) => bookmarks.isSaved(phrase.id))
              .toList(growable: false);
          final completedActivities = bookmarks.completedActivities;

          if (favoriteDialects.isEmpty &&
              savedPhrases.isEmpty &&
              completedActivities.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 56,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Nothing saved yet',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap the heart icon on any dialect, bookmark a phrase, or complete a lesson/quiz to see it here.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              if (favoriteDialects.isNotEmpty) ...[
                Text(
                  'Favorite Dialects (${favoriteDialects.length})',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                for (final region in favoriteDialects)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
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
                      trailing: IconButton(
                        tooltip: 'Remove from favorites',
                        onPressed: () =>
                            bookmarks.toggleDialectFavorite(region.id),
                        icon: const Icon(
                          Icons.favorite,
                          color: Color(0xFFD32F2F),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
              ],
              if (completedActivities.isNotEmpty) ...[
                Text(
                  'Completed Activities (${completedActivities.length})',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                for (final activity in completedActivities)
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      dense: true,
                      leading: Icon(
                        Icons.check_circle,
                        color: scheme.primary,
                      ),
                      title: Text(
                        activity,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
              ],
              if (savedPhrases.isNotEmpty) ...[
                Text(
                  'Saved Phrases (${savedPhrases.length})',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                for (final phrase in savedPhrases)
                  PhraseCard(
                    phrase: phrase,
                    isSaved: true,
                    onToggleSave: () => bookmarks.toggle(phrase.id),
                    isPlaying: audio.isPlaying(phrase.id),
                    onToggleAudio: () => audio.toggle(
                      phrase.id,
                      text: '${phrase.expression}. ${phrase.example}',
                      dialectName: phrase.dialectName,
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
