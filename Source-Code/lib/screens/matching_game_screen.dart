import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../models/dialect_models.dart';
import '../services/bookmark_service.dart';

class _MatchPair {
  const _MatchPair({
    required this.id,
    required this.dialectName,
    required this.accentColor,
    required this.word,
    required this.meaning,
  });

  final String id;
  final String dialectName;
  final Color accentColor;
  final DialectWord word;
  final String meaning;
}

class MatchingGameScreen extends StatefulWidget {
  const MatchingGameScreen({super.key, this.bookmarks});

  final BookmarkService? bookmarks;

  @override
  State<MatchingGameScreen> createState() => _MatchingGameScreenState();
}

class _MatchingGameScreenState extends State<MatchingGameScreen> {
  static const _pairCount = 5;
  final Random _random = Random();

  late List<_MatchPair> _words;
  late List<_MatchPair> _meanings;
  final Set<String> _matchedIds = <String>{};

  String? _selectedWordId;
  String? _wrongPairMessage;
  int _attempts = 0;

  @override
  void initState() {
    super.initState();
    _setupRound();
  }

  void _setupRound() {
    final pool = <({DialectRegion region, DialectWord word})>[
      for (final region in dialectRegions)
        for (final word in region.sampleWords) (region: region, word: word),
    ]..shuffle(_random);

    final selected = pool.take(_pairCount).toList(growable: false);
    final pairs = selected
        .map(
          (entry) => _MatchPair(
            id: '${entry.region.id}-${entry.word.word}',
            dialectName: entry.region.name,
            accentColor: entry.region.accentColor,
            word: entry.word,
            meaning: entry.word.meaning,
          ),
        )
        .toList(growable: false);

    _words = List<_MatchPair>.from(pairs);
    _meanings = List<_MatchPair>.from(pairs)..shuffle(_random);
    _matchedIds.clear();
    _selectedWordId = null;
    _wrongPairMessage = null;
    _attempts = 0;
  }

  void _onWordTap(String id) {
    if (_matchedIds.contains(id)) return;
    setState(() {
      _selectedWordId = _selectedWordId == id ? null : id;
      _wrongPairMessage = null;
    });
  }

  void _onMeaningTap(String id) {
    if (_matchedIds.contains(id)) return;
    if (_selectedWordId == null) {
      setState(() {
        _wrongPairMessage = 'Tap a dialect word on the left first.';
      });
      return;
    }

    setState(() {
      _attempts += 1;
      if (_selectedWordId == id) {
        _matchedIds.add(id);
        _selectedWordId = null;
        _wrongPairMessage = null;
        if (_matchedIds.length == _words.length) {
          widget.bookmarks?.recordActivity(
            'Matching Game • ${_words.length} pairs in $_attempts attempts',
          );
        }
      } else {
        _wrongPairMessage = 'Not a match yet — try again!';
        _selectedWordId = null;
      }
    });
  }

  void _restart() {
    setState(_setupRound);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isComplete = _matchedIds.length == _words.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Word Matching Game'),
        actions: [
          IconButton(
            tooltip: 'New round',
            onPressed: _restart,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: isComplete
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.celebration_outlined,
                          size: 56,
                          color: scheme.primary,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'All Pairs Matched!',
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Completed ${_words.length} pairs in $_attempts attempts.',
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 20),
                        FilledButton.icon(
                          onPressed: _restart,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Play Again'),
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Back to Home'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                Text(
                  'Tap a dialect word on the left, then tap its matching meaning on the right.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.check_circle_outline, size: 16),
                      label:
                          Text('Matched: ${_matchedIds.length}/${_words.length}'),
                      visualDensity: VisualDensity.compact,
                    ),
                    Chip(
                      avatar: const Icon(Icons.touch_app_outlined, size: 16),
                      label: Text('Attempts: $_attempts'),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                if (_wrongPairMessage != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.errorContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _wrongPairMessage!,
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onErrorContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Words',
                            style: textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8),
                          for (final item in _words)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _MatchTile(
                                title: item.word.word,
                                subtitle: item.dialectName,
                                isMatched: _matchedIds.contains(item.id),
                                isSelected: _selectedWordId == item.id,
                                accentColor: item.accentColor,
                                onTap: () => _onWordTap(item.id),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Meanings',
                            style: textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8),
                          for (final item in _meanings)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _MatchTile(
                                title: item.meaning,
                                isMatched: _matchedIds.contains(item.id),
                                isSelected: false,
                                accentColor: scheme.primary,
                                onTap: () => _onMeaningTap(item.id),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}

class _MatchTile extends StatelessWidget {
  const _MatchTile({
    required this.title,
    this.subtitle,
    required this.isMatched,
    required this.isSelected,
    required this.accentColor,
    required this.onTap,
  });

  final String title;
  final String? subtitle;
  final bool isMatched;
  final bool isSelected;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    Color? backgroundColor;
    Color borderColor = scheme.outlineVariant;
    double borderWidth = 1;

    if (isMatched) {
      backgroundColor = const Color(0xFFE6F4EA);
      borderColor = const Color(0xFF2E7D32);
      borderWidth = 1.5;
    } else if (isSelected) {
      backgroundColor = scheme.primaryContainer;
      borderColor = scheme.primary;
      borderWidth = 2;
    }

    return Card(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: borderColor, width: borderWidth),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isMatched ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isMatched ? Colors.black87 : scheme.onSurface,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: textTheme.labelSmall?.copyWith(
                          color: isMatched ? Colors.black54 : accentColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (isMatched)
                const Icon(
                  Icons.check_circle,
                  color: Color(0xFF2E7D32),
                  size: 18,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
