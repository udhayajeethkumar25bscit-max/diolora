import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../models/dialect_models.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import '../widgets/audio_play_button.dart';

class _QuizQuestion {
  const _QuizQuestion({
    required this.dialectName,
    required this.accentColor,
    required this.word,
    required this.options,
    required this.correctIndex,
  });

  final String dialectName;
  final Color accentColor;
  final DialectWord word;
  final List<String> options;
  final int correctIndex;
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.audio,
    this.bookmarks,
  });

  final AudioPlaybackService audio;
  final BookmarkService? bookmarks;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const _questionCount = 5;
  final Random _random = Random();

  late List<_QuizQuestion> _questions;
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _questions = _buildQuestions();
  }

  List<_QuizQuestion> _buildQuestions() {
    final pool = <({DialectRegion region, DialectWord word})>[
      for (final region in dialectRegions)
        for (final word in region.sampleWords) (region: region, word: word),
    ]..shuffle(_random);

    final selected = pool.take(_questionCount).toList(growable: false);
    final allMeanings = pool.map((e) => e.word.meaning).toSet().toList();

    return selected.map((entry) {
      final distractors = allMeanings
          .where((meaning) => meaning != entry.word.meaning)
          .toList()
        ..shuffle(_random);
      final options = <String>[
        entry.word.meaning,
        ...distractors.take(3),
      ]..shuffle(_random);

      return _QuizQuestion(
        dialectName: entry.region.name,
        accentColor: entry.region.accentColor,
        word: entry.word,
        options: options,
        correctIndex: options.indexOf(entry.word.meaning),
      );
    }).toList(growable: false);
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _questions[_currentIndex].correctIndex) {
        _score += 1;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentIndex + 1 >= _questions.length) {
        _finished = true;
        widget.bookmarks?.recordActivity(
          'Dialect Quiz • Scored $_score/${_questions.length}',
        );
      } else {
        _currentIndex += 1;
        _selectedOption = null;
      }
    });
  }

  void _restartQuiz() {
    setState(() {
      _questions = _buildQuestions();
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    if (_finished) {
      final message = _score == _questions.length
          ? 'Perfect score! You know your regional dialects well.'
          : _score >= 3
              ? 'Great job! Keep exploring more dialects to master them all.'
              : 'Nice try! Revisit the dialect cards and try another round.';

      return Scaffold(
        appBar: AppBar(title: const Text('Dialect Quiz')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _score >= 3
                          ? Icons.emoji_events_outlined
                          : Icons.school_outlined,
                      size: 56,
                      color: scheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Quiz Complete',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$_score / ${_questions.length}',
                      style: textTheme.displaySmall?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _restartQuiz,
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
        ),
      );
    }

    final question = _questions[_currentIndex];
    final answered = _selectedOption != null;
    final progress = (_currentIndex + 1) / _questions.length;
    final audioKey = 'quiz-${question.dialectName}-${question.word.word}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dialect Quiz'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Chip(
                label: Text('Score: $_score'),
                visualDensity: VisualDensity.compact,
              ),
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.audio,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Row(
                children: [
                  Text(
                    'Question ${_currentIndex + 1} of ${_questions.length}',
                    style: textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    question.dialectName,
                    style: textTheme.labelMedium?.copyWith(
                      color: question.accentColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                ),
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'What does this word mean?',
                        style: textTheme.labelLarge?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              question.word.word,
                              style: textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          AudioPlayButton(
                            compact: true,
                            isPlaying: widget.audio.isPlaying(audioKey),
                            onPressed: () => widget.audio.toggle(
                              audioKey,
                              text: question.word.word,
                              dialectName: question.dialectName,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '/${question.word.pronunciation}/ • ${question.word.partOfSpeech}',
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.primary,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              for (var i = 0; i < question.options.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _OptionTile(
                    label: question.options[i],
                    isAnswered: answered,
                    isSelected: _selectedOption == i,
                    isCorrect: i == question.correctIndex,
                    onTap: () => _selectOption(i),
                  ),
                ),
              if (answered) ...[
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: _nextQuestion,
                  icon: Icon(
                    _currentIndex + 1 >= _questions.length
                        ? Icons.flag_outlined
                        : Icons.arrow_forward,
                  ),
                  label: Text(
                    _currentIndex + 1 >= _questions.length
                        ? 'See Results'
                        : 'Next Question',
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

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.isAnswered,
    required this.isSelected,
    required this.isCorrect,
    required this.onTap,
  });

  final String label;
  final bool isAnswered;
  final bool isSelected;
  final bool isCorrect;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    Color? backgroundColor;
    Color borderColor = scheme.outlineVariant;
    IconData? trailingIcon;
    Color? iconColor;

    if (isAnswered) {
      if (isCorrect) {
        backgroundColor = const Color(0xFFE6F4EA);
        borderColor = const Color(0xFF2E7D32);
        trailingIcon = Icons.check_circle;
        iconColor = const Color(0xFF2E7D32);
      } else if (isSelected) {
        backgroundColor = const Color(0xFFFCE8E6);
        borderColor = const Color(0xFFC62828);
        trailingIcon = Icons.cancel;
        iconColor = const Color(0xFFC62828);
      }
    }

    return Card(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor, width: isAnswered && (isCorrect || isSelected) ? 1.5 : 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isAnswered ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodyMedium?.copyWith(
                    color: isAnswered && (isCorrect || isSelected)
                        ? Colors.black87
                        : scheme.onSurface,
                    fontWeight: isAnswered && isCorrect
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                ),
              ),
              if (trailingIcon != null)
                Icon(trailingIcon, color: iconColor, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
