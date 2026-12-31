import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import '../widgets/phrase_card.dart';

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
          final savedPhrases = allPhrases
              .where((phrase) => bookmarks.isSaved(phrase.id))
              .toList(growable: false);

          if (savedPhrases.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.bookmark_border,
                      size: 56,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No saved phrases yet',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap the bookmark icon on any dialect phrase to keep it here for offline reference.',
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
              Text(
                '${savedPhrases.length} bookmarked ${savedPhrases.length == 1 ? 'phrase' : 'phrases'}',
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              for (final phrase in savedPhrases)
                PhraseCard(
                  phrase: phrase,
                  isSaved: true,
                  onToggleSave: () => bookmarks.toggle(phrase.id),
                  isPlaying: audio.isPlaying(phrase.id),
                  onToggleAudio: () =>
                      audio.toggle(phrase.id, text: phrase.example),
                ),
            ],
          );
        },
      ),
    );
  }
}
