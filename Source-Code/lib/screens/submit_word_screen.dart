import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../models/word_contribution_model.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import '../widgets/audio_play_button.dart';

class SubmitWordScreen extends StatefulWidget {
  const SubmitWordScreen({
    super.key,
    required this.bookmarks,
    required this.audio,
  });

  final BookmarkService bookmarks;
  final AudioPlaybackService audio;

  @override
  State<SubmitWordScreen> createState() => _SubmitWordScreenState();
}

class _SubmitWordScreenState extends State<SubmitWordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _wordController = TextEditingController();
  final _pronunciationController = TextEditingController();
  final _meaningController = TextEditingController();
  final _audioController = TextEditingController();

  late String _selectedDialect;
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    _selectedDialect = dialectRegions.first.name;
  }

  @override
  void dispose() {
    _wordController.dispose();
    _pronunciationController.dispose();
    _meaningController.dispose();
    _audioController.dispose();
    super.dispose();
  }

  void _toggleRecording() {
    setState(() {
      if (_isRecording) {
        _isRecording = false;
        final stamp = DateTime.now()
            .toIso8601String()
            .replaceAll(':', '-')
            .split('.')
            .first;
        _audioController.text = 'voice_clip_$stamp.m4a';
      } else {
        _isRecording = true;
      }
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final contribution = WordContribution(
      dialectName: _selectedDialect,
      word: _wordController.text.trim(),
      pronunciation: _pronunciationController.text.trim(),
      meaning: _meaningController.text.trim(),
      audioReference: _audioController.text.trim(),
    );

    await widget.bookmarks.addWordContribution(contribution);
    if (!mounted) return;

    _formKey.currentState!.reset();
    _wordController.clear();
    _pronunciationController.clear();
    _meaningController.clear();
    _audioController.clear();
    setState(() => _isRecording = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Submitted "${contribution.word}" with audio reference.',
        ),
      ),
    );
  }

  String? _required(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter $label';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Submit Word & Audio',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge([widget.bookmarks, widget.audio]),
        builder: (context, _) {
          final items = widget.bookmarks.wordContributions;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Text(
                'Add a dialect word, its meaning, and an audio clip reference or voice sample.',
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DropdownButtonFormField<String>(
                          initialValue: _selectedDialect,
                          decoration: const InputDecoration(
                            labelText: 'Dialect',
                            prefixIcon: Icon(Icons.translate_outlined),
                          ),
                          items: [
                            for (final region in dialectRegions)
                              DropdownMenuItem<String>(
                                value: region.name,
                                child: Text(region.name),
                              ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedDialect = value);
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _wordController,
                          decoration: const InputDecoration(
                            labelText: 'Word / Expression',
                            hintText: 'e.g., Thoothu',
                            prefixIcon: Icon(Icons.text_fields_outlined),
                          ),
                          validator: (v) => _required(v, 'a word'),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _pronunciationController,
                          decoration: const InputDecoration(
                            labelText: 'Pronunciation (optional)',
                            hintText: 'e.g., thoo-thu',
                            prefixIcon: Icon(Icons.record_voice_over_outlined),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _meaningController,
                          maxLines: 2,
                          decoration: const InputDecoration(
                            labelText: 'Meaning',
                            hintText: 'Explain what this word means...',
                            alignLabelWithHint: true,
                          ),
                          validator: (v) => _required(v, 'the meaning'),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _audioController,
                          decoration: const InputDecoration(
                            labelText: 'Audio File / Clip Reference',
                            hintText: 'e.g., voice_clip.m4a or audio URL',
                            prefixIcon: Icon(Icons.audiotrack_outlined),
                          ),
                          validator: (v) => _required(v, 'an audio clip or link'),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          onPressed: _toggleRecording,
                          icon: Icon(
                            _isRecording
                                ? Icons.stop_circle_outlined
                                : Icons.mic_none_outlined,
                            color: _isRecording
                                ? const Color(0xFFD32F2F)
                                : null,
                          ),
                          label: Text(
                            _isRecording
                                ? 'Stop Recording (Attach Clip)'
                                : 'Record Voice Sample (Simulated)',
                          ),
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: _submit,
                          icon: const Icon(Icons.upload_outlined),
                          label: const Text('Submit Word & Audio'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (items.isNotEmpty) ...[
                const SizedBox(height: 22),
                Text(
                  'Submitted Words (${items.length})',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                for (var i = 0; i < items.length; i++)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  items[i].word,
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              Chip(
                                label: Text(items[i].dialectName),
                                visualDensity: VisualDensity.compact,
                              ),
                              const SizedBox(width: 6),
                              AudioPlayButton(
                                compact: true,
                                isPlaying:
                                    widget.audio.isPlaying('word-sub-$i'),
                                onPressed: () => widget.audio.toggle(
                                  'word-sub-$i',
                                  text: items[i].word,
                                  dialectName: items[i].dialectName,
                                ),
                              ),
                            ],
                          ),
                          if (items[i].pronunciation.isNotEmpty)
                            Text(
                              '/${items[i].pronunciation}/',
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.primary,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          const SizedBox(height: 4),
                          Text(
                            items[i].meaning,
                            style: textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(
                                Icons.audiotrack_outlined,
                                size: 14,
                                color: scheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  items[i].audioReference,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.labelSmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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
