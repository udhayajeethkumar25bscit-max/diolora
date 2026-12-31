import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../models/dialect_models.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import '../widgets/phrase_card.dart';

class PhrasesScreen extends StatefulWidget {
  const PhrasesScreen({
    super.key,
    required this.bookmarks,
    required this.audio,
  });

  final BookmarkService bookmarks;
  final AudioPlaybackService audio;

  @override
  State<PhrasesScreen> createState() => _PhrasesScreenState();
}

class _PhrasesScreenState extends State<PhrasesScreen> {
  String _selectedCategory = 'All';
  String _query = '';

  List<DialectPhrase> get _filteredPhrases {
    final q = _query.trim().toLowerCase();
    return allPhrases.where((phrase) {
      final matchesCategory =
          _selectedCategory == 'All' || phrase.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (q.isEmpty) return true;
      return phrase.expression.toLowerCase().contains(q) ||
          phrase.englishMeaning.toLowerCase().contains(q) ||
          phrase.dialectName.toLowerCase().contains(q) ||
          phrase.standardForm.toLowerCase().contains(q);
    }).toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final phrases = _filteredPhrases;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Phrases',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge([widget.bookmarks, widget.audio]),
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search expressions or meanings...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: scheme.surfaceContainerLow,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: phraseCategories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = phraseCategories[index];
                    return FilterChip(
                      label: Text(category),
                      selected: _selectedCategory == category,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              if (phrases.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Column(
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        size: 48,
                        color: scheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 12),
                      Text('No phrases match', style: textTheme.titleMedium),
                    ],
                  ),
                )
              else
                for (final phrase in phrases)
                  PhraseCard(
                    phrase: phrase,
                    isSaved: widget.bookmarks.isSaved(phrase.id),
                    onToggleSave: () => widget.bookmarks.toggle(phrase.id),
                    isPlaying: widget.audio.isPlaying(phrase.id),
                    onToggleAudio: () => widget.audio.toggle(
                      phrase.id,
                      text: '${phrase.expression}. ${phrase.example}',
                      dialectName: phrase.dialectName,
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
