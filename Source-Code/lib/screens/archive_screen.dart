import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../models/dialect_models.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import '../widgets/dialect_archive_card.dart';
import 'dialect_detail_screen.dart';

class DialectArchiveScreen extends StatefulWidget {
  const DialectArchiveScreen({
    super.key,
    required this.bookmarks,
    required this.audio,
  });

  final BookmarkService bookmarks;
  final AudioPlaybackService audio;

  @override
  State<DialectArchiveScreen> createState() => _DialectArchiveScreenState();
}

class _DialectArchiveScreenState extends State<DialectArchiveScreen> {
  String _selectedRegion = 'All';
  String _selectedState = 'All';
  String _selectedLanguage = 'All';

  List<String> get _regions => [
        'All',
        ...dialectRegions.map((r) => r.macroRegion).toSet().toList()..sort(),
      ];

  List<String> get _states => [
        'All',
        ...dialectRegions.map((r) => r.state).toSet().toList()..sort(),
      ];

  List<String> get _languages => [
        'All',
        ...dialectRegions.map((r) => r.language).toSet().toList()..sort(),
      ];

  bool get _hasActiveFilters =>
      _selectedRegion != 'All' ||
      _selectedState != 'All' ||
      _selectedLanguage != 'All';

  List<DialectRegion> get _filteredDialects {
    return dialectRegions.where((region) {
      final matchesRegion =
          _selectedRegion == 'All' || region.macroRegion == _selectedRegion;
      final matchesState =
          _selectedState == 'All' || region.state == _selectedState;
      final matchesLanguage =
          _selectedLanguage == 'All' || region.language == _selectedLanguage;
      return matchesRegion && matchesState && matchesLanguage;
    }).toList(growable: false);
  }

  void _clearFilters() {
    setState(() {
      _selectedRegion = 'All';
      _selectedState = 'All';
      _selectedLanguage = 'All';
    });
  }

  void _openDialect(DialectRegion region) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DialectDetailScreen(
          region: region,
          bookmarks: widget.bookmarks,
          audio: widget.audio,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final filtered = _filteredDialects;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dialect Archive',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (_hasActiveFilters)
            TextButton(
              onPressed: _clearFilters,
              child: const Text('Clear'),
            ),
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.bookmarks,
        builder: (context, _) {
          return LayoutBuilder(
            builder: (context, constraints) {
          final crossAxisCount = constraints.maxWidth >= 700 ? 3 : 2;
          final useList = constraints.maxWidth < 360;

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Filter dialects by region, state, and language.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _FilterRow(
                        label: 'Region',
                        options: _regions,
                        selected: _selectedRegion,
                        onSelected: (value) =>
                            setState(() => _selectedRegion = value),
                      ),
                      const SizedBox(height: 8),
                      _FilterRow(
                        label: 'State',
                        options: _states,
                        selected: _selectedState,
                        onSelected: (value) =>
                            setState(() => _selectedState = value),
                      ),
                      const SizedBox(height: 8),
                      _FilterRow(
                        label: 'Language',
                        options: _languages,
                        selected: _selectedLanguage,
                        onSelected: (value) =>
                            setState(() => _selectedLanguage = value),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text(
                            '${filtered.length} ${filtered.length == 1 ? 'dialect' : 'dialects'} shown',
                            style: textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (_hasActiveFilters) ...[
                            const Spacer(),
                            TextButton.icon(
                              onPressed: _clearFilters,
                              icon: const Icon(Icons.filter_alt_off_outlined,
                                  size: 16),
                              label: const Text('Reset filters'),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (filtered.isEmpty)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
                  sliver: SliverToBoxAdapter(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          children: [
                            Icon(
                              Icons.filter_list_off_outlined,
                              size: 44,
                              color: scheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'No dialects match these filters',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Try loosening your region, state, or language selection.',
                              textAlign: TextAlign.center,
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 14),
                            FilledButton.tonal(
                              onPressed: _clearFilters,
                              child: const Text('Clear all filters'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              else if (useList)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: SliverList.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final region = filtered[index];
                      return SizedBox(
                        height: 220,
                        child: DialectArchiveCard(
                          region: region,
                          isFavorite:
                              widget.bookmarks.isDialectFavorite(region.id),
                          onToggleFavorite: () =>
                              widget.bookmarks.toggleDialectFavorite(region.id),
                          onTap: () => _openDialect(region),
                        ),
                      );
                    },
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      mainAxisExtent: 230,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final region = filtered[index];
                        return DialectArchiveCard(
                          region: region,
                          isFavorite:
                              widget.bookmarks.isDialectFavorite(region.id),
                          onToggleFavorite: () =>
                              widget.bookmarks.toggleDialectFavorite(region.id),
                          onTap: () => _openDialect(region),
                        );
                      },
                      childCount: filtered.length,
                    ),
                  ),
                ),
            ],
          );
          },
        );
        },
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.label,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        SizedBox(
          width: 68,
          child: Text(
            label,
            style: textTheme.labelMedium?.copyWith(
              color: scheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(
          child: SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: options.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final option = options[index];
                return FilterChip(
                  label: Text(option),
                  visualDensity: VisualDensity.compact,
                  selected: selected == option,
                  onSelected: (_) => onSelected(option),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
