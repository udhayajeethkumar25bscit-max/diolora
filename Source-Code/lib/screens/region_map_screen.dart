import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../models/dialect_models.dart';
import '../services/audio_playback_service.dart';
import '../services/bookmark_service.dart';
import '../widgets/region_map_widget.dart';
import 'dialect_detail_screen.dart';

class RegionMapScreen extends StatefulWidget {
  const RegionMapScreen({
    super.key,
    required this.bookmarks,
    required this.audio,
  });

  final BookmarkService bookmarks;
  final AudioPlaybackService audio;

  @override
  State<RegionMapScreen> createState() => _RegionMapScreenState();
}

class _RegionMapScreenState extends State<RegionMapScreen> {
  late DialectRegion _selectedRegion;

  @override
  void initState() {
    super.initState();
    _selectedRegion = dialectRegions.first;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dialect Region Maps',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            'Tap any pin or dialect chip to inspect its geographic area and coordinates.',
            style: textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          RegionMapWidget(
            regions: dialectRegions,
            selectedRegionId: _selectedRegion.id,
            height: 290,
            onSelectRegion: (region) {
              setState(() => _selectedRegion = region);
            },
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: dialectRegions.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final region = dialectRegions[index];
                return FilterChip(
                  label: Text(region.name),
                  selected: _selectedRegion.id == region.id,
                  onSelected: (_) => setState(() => _selectedRegion = region),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor:
                            _selectedRegion.accentColor.withValues(alpha: 0.14),
                        foregroundColor: _selectedRegion.accentColor,
                        child: const Icon(Icons.location_on_outlined),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _selectedRegion.name,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              '${_selectedRegion.region} • ${_selectedRegion.state}',
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.public_outlined, size: 16),
                        label: Text(_selectedRegion.macroRegion),
                        visualDensity: VisualDensity.compact,
                      ),
                      Chip(
                        avatar: const Icon(Icons.translate_outlined, size: 16),
                        label: Text(_selectedRegion.language),
                        visualDensity: VisualDensity.compact,
                      ),
                      Chip(
                        avatar:
                            const Icon(Icons.my_location_outlined, size: 16),
                        label: Text(_selectedRegion.coordinates),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _selectedRegion.description,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => DialectDetailScreen(
                            region: _selectedRegion,
                            bookmarks: widget.bookmarks,
                            audio: widget.audio,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.arrow_forward),
                    label: Text('Explore ${_selectedRegion.name}'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
