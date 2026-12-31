import 'package:material_ui/material_ui.dart';

import '../models/dialect_models.dart';
import '../services/audio_playback_service.dart';
import 'audio_play_button.dart';

class LearnTodayCard extends StatelessWidget {
  const LearnTodayCard({
    super.key,
    required this.region,
    required this.phrase,
    required this.audio,
    required this.isCompleted,
    required this.onToggleComplete,
    required this.onOpenLesson,
  });

  final DialectRegion region;
  final DialectPhrase phrase;
  final AudioPlaybackService audio;
  final bool isCompleted;
  final VoidCallback onToggleComplete;
  final VoidCallback onOpenLesson;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final audioKey = 'learn-today-${phrase.id}';
    final isPlaying = audio.isPlaying(audioKey);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_stories_outlined,
                        size: 14,
                        color: scheme.onPrimaryContainer,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'LEARN TODAY',
                        style: textTheme.labelSmall?.copyWith(
                          color: scheme.onPrimaryContainer,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Text(
                  region.name,
                  style: textTheme.labelMedium?.copyWith(
                    color: region.accentColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              phrase.expression,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '/${phrase.pronunciation}/',
                    style: textTheme.bodySmall?.copyWith(
                      color: scheme.primary,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                AudioPlayButton(
                  isPlaying: isPlaying,
                  onPressed: () => audio.toggle(
                    audioKey,
                    text: '${phrase.expression}. ${phrase.example}',
                    dialectName: region.name,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              phrase.englishMeaning,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Standard: ${phrase.standardForm}',
              style: textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Tip',
                    style: textTheme.labelSmall?.copyWith(
                      color: region.accentColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    region.pronunciationNotes.first,
                    style: textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onToggleComplete,
                    icon: Icon(
                      isCompleted
                          ? Icons.check_circle
                          : Icons.check_circle_outline,
                    ),
                    label: Text(isCompleted ? 'Learned!' : 'Mark Learned'),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: onOpenLesson,
                  child: const Text('Full Lesson'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
