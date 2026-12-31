import 'package:material_ui/material_ui.dart';

class _SymbolEntry {
  const _SymbolEntry({
    required this.symbol,
    required this.meaning,
    required this.example,
  });

  final String symbol;
  final String meaning;
  final String example;
}

const List<_SymbolEntry> _symbolEntries = [
  _SymbolEntry(
    symbol: 'CAPS',
    meaning: 'Stressed beat (say louder)',
    example: 'EN-nan-ga',
  ),
  _SymbolEntry(
    symbol: 'aa / ee / oo',
    meaning: 'Long vowel (hold slightly)',
    example: 'kaa haal baa',
  ),
  _SymbolEntry(
    symbol: '-',
    meaning: 'Syllable break',
    example: 'kon-jam',
  ),
  _SymbolEntry(
    symbol: 'kh',
    meaning: 'Soft throat breath sound',
    example: 'dreekh',
  ),
  _SymbolEntry(
    symbol: 'zh / lh',
    meaning: 'Soft curled-tongue sound',
    example: 'pa-zham',
  ),
];

/// Converts a hyphenated pronunciation like `en-nan-ga` into simple
/// stress-symbol notation (`EN-nan-ga`).
String formatSimpleStress(String pronunciation) {
  final words = pronunciation.trim().split(RegExp(r'\s+'));
  return words.map((word) {
    final parts = word.split('-');
    if (parts.isEmpty) return word;
    parts[0] = parts[0].toUpperCase();
    return parts.join('-');
  }).join(' ');
}

class PronunciationSymbolLegend extends StatelessWidget {
  const PronunciationSymbolLegend({super.key, this.accentColor});

  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final highlight = accentColor ?? scheme.primary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.abc_outlined, size: 18, color: highlight),
              const SizedBox(width: 6),
              Text(
                'Simple Symbol Key',
                style: textTheme.labelLarge?.copyWith(
                  color: highlight,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final entry in _symbolEntries)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 86,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: highlight.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      entry.symbol,
                      textAlign: TextAlign.center,
                      style: textTheme.labelSmall?.copyWith(
                        color: highlight,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '${entry.meaning} (e.g., ${entry.example})',
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
