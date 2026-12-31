import 'package:material_ui/material_ui.dart';

import '../models/dialect_models.dart';
import '../services/bookmark_service.dart';
import '../widgets/phrase_card.dart';

class DialectDetailScreen extends StatelessWidget {
  const DialectDetailScreen({
    super.key,
    required this.region,
    required this.bookmarks,
  });

  final DialectRegion region;
  final BookmarkService bookmarks;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(region.name)),
      body: ListenableBuilder(
        listenable: bookmarks,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: region.accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: region.accentColor.withValues(alpha: 0.25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Chip(
                          label: Text(region.language),
                          visualDensity: VisualDensity.compact,
                        ),
                        Chip(
                          avatar: const Icon(Icons.group_outlined, size: 16),
                          label: Text(region.speakers),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      region.region,
                      style: textTheme.titleSmall?.copyWith(
                        color: region.accentColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      region.description,
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurface,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Signature word: "${region.highlightWord}"',
                      style: textTheme.labelLarge?.copyWith(
                        color: region.accentColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Common Phrases (${region.phrases.length})',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              for (final phrase in region.phrases)
                PhraseCard(
                  phrase: phrase,
                  isSaved: bookmarks.isSaved(phrase.id),
                  onToggleSave: () => bookmarks.toggle(phrase.id),
                  showDialectBadge: false,
                ),
            ],
          );
        },
      ),
    );
  }
}
