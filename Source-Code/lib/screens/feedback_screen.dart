import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../models/feedback_report_model.dart';
import '../services/bookmark_service.dart';

const List<String> _reportCategories = [
  'Incorrect Meaning',
  'Pronunciation Issue',
  'History / Cultural Note',
  'Audio Clip',
  'Other',
];

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({
    super.key,
    required this.bookmarks,
    this.initialDialect,
  });

  final BookmarkService bookmarks;
  final String? initialDialect;

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final _formKey = GlobalKey<FormState>();
  final _detailsController = TextEditingController();

  late String _selectedDialect;
  String _selectedCategory = _reportCategories.first;

  List<String> get _dialectOptions => [
        'General App',
        for (final region in dialectRegions) region.name,
      ];

  @override
  void initState() {
    super.initState();
    _selectedDialect = widget.initialDialect ?? 'General App';
    if (!_dialectOptions.contains(_selectedDialect)) {
      _selectedDialect = 'General App';
    }
  }

  @override
  void dispose() {
    _detailsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final report = FeedbackReport(
      dialectName: _selectedDialect,
      category: _selectedCategory,
      details: _detailsController.text.trim(),
    );

    await widget.bookmarks.addFeedbackReport(report);
    if (!mounted) return;

    _detailsController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Thank you! Report saved for "${report.dialectName}".',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Feedback & Report',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListenableBuilder(
        listenable: widget.bookmarks,
        builder: (context, _) {
          final reports = widget.bookmarks.feedbackReports;

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Text(
                'Spotted an inaccurate meaning, pronunciation, or cultural note? Report it here so we can improve Dialora.',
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
                            labelText: 'Dialect / Area',
                            prefixIcon: Icon(Icons.translate_outlined),
                          ),
                          items: [
                            for (final option in _dialectOptions)
                              DropdownMenuItem<String>(
                                value: option,
                                child: Text(option),
                              ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedDialect = value);
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: _selectedCategory,
                          decoration: const InputDecoration(
                            labelText: 'Issue Type',
                            prefixIcon: Icon(Icons.flag_outlined),
                          ),
                          items: [
                            for (final category in _reportCategories)
                              DropdownMenuItem<String>(
                                value: category,
                                child: Text(category),
                              ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedCategory = value);
                            }
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _detailsController,
                          maxLines: 4,
                          decoration: const InputDecoration(
                            labelText: 'Describe the Issue or Suggestion',
                            hintText:
                                'Tell us what looks incorrect and suggest the right information...',
                            alignLabelWithHint: true,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please describe the issue or feedback';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: _submit,
                          icon: const Icon(Icons.send_outlined),
                          label: const Text('Submit Feedback'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (reports.isNotEmpty) ...[
                const SizedBox(height: 22),
                Text(
                  'Submitted Reports (${reports.length})',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                for (final report in reports)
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
                                  report.dialectName,
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              Chip(
                                label: Text(report.category),
                                visualDensity: VisualDensity.compact,
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            report.details,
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
