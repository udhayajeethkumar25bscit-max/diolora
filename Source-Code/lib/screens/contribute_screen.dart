import 'package:material_ui/material_ui.dart';

import '../models/contribution_model.dart';
import '../services/bookmark_service.dart';

class ContributeDialectScreen extends StatefulWidget {
  const ContributeDialectScreen({super.key, required this.bookmarks});

  final BookmarkService bookmarks;

  @override
  State<ContributeDialectScreen> createState() =>
      _ContributeDialectScreenState();
}

class _ContributeDialectScreenState extends State<ContributeDialectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _regionController = TextEditingController();
  final _stateController = TextEditingController();
  final _languageController = TextEditingController();
  final _wordController = TextEditingController();
  final _meaningController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _regionController.dispose();
    _stateController.dispose();
    _languageController.dispose();
    _wordController.dispose();
    _meaningController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final contribution = DialectContribution(
      dialectName: _nameController.text.trim(),
      region: _regionController.text.trim(),
      state: _stateController.text.trim(),
      language: _languageController.text.trim(),
      sampleWord: _wordController.text.trim(),
      meaning: _meaningController.text.trim(),
      description: _descriptionController.text.trim(),
    );

    await widget.bookmarks.addContribution(contribution);
    if (!mounted) return;

    _formKey.currentState!.reset();
    _nameController.clear();
    _regionController.clear();
    _stateController.clear();
    _languageController.clear();
    _wordController.clear();
    _meaningController.clear();
    _descriptionController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Saved "${contribution.dialectName}" contribution locally.',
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
          'Contribute Dialect',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListenableBuilder(
        listenable: widget.bookmarks,
        builder: (context, _) {
          final submissions = widget.bookmarks.contributions;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Text(
                'Share a regional dialect, sample word, and cultural note. Submissions are saved locally on your device.',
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
                        TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: 'Dialect Name',
                            hintText: 'e.g., Chettinad Tamil',
                            prefixIcon: Icon(Icons.record_voice_over_outlined),
                          ),
                          validator: (v) => _required(v, 'a dialect name'),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _regionController,
                          decoration: const InputDecoration(
                            labelText: 'Region',
                            hintText: 'e.g., Karaikudi & Sivaganga',
                            prefixIcon: Icon(Icons.location_on_outlined),
                          ),
                          validator: (v) => _required(v, 'a region'),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _stateController,
                                decoration: const InputDecoration(
                                  labelText: 'State',
                                  hintText: 'e.g., Tamil Nadu',
                                ),
                                validator: (v) => _required(v, 'a state'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextFormField(
                                controller: _languageController,
                                decoration: const InputDecoration(
                                  labelText: 'Language',
                                  hintText: 'e.g., Tamil',
                                ),
                                validator: (v) => _required(v, 'a language'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _wordController,
                                decoration: const InputDecoration(
                                  labelText: 'Sample Word',
                                  hintText: 'e.g., Aachi',
                                ),
                                validator: (v) => _required(v, 'a sample word'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextFormField(
                                controller: _meaningController,
                                decoration: const InputDecoration(
                                  labelText: 'Meaning',
                                  hintText: 'e.g., Grandmother',
                                ),
                                validator: (v) => _required(v, 'the meaning'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _descriptionController,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            labelText: 'Short Description / History',
                            hintText:
                                'Share where it is spoken and what makes it unique...',
                            alignLabelWithHint: true,
                          ),
                          validator: (v) => _required(v, 'a description'),
                        ),
                        const SizedBox(height: 18),
                        FilledButton.icon(
                          onPressed: _submit,
                          icon: const Icon(Icons.send_outlined),
                          label: const Text('Submit Dialect'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (submissions.isNotEmpty) ...[
                const SizedBox(height: 22),
                Text(
                  'Your Submissions (${submissions.length})',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                for (final item in submissions)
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
                                  item.dialectName,
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              Chip(
                                label: Text(item.language),
                                visualDensity: VisualDensity.compact,
                              ),
                            ],
                          ),
                          Text(
                            '${item.region} • ${item.state}',
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '"${item.sampleWord}" — ${item.meaning}',
                            style: textTheme.bodyMedium?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.description,
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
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
