import 'package:material_ui/material_ui.dart';

import '../data/dialect_data.dart';
import '../services/bookmark_service.dart';
import '../widgets/dialect_archive_card.dart';
import 'dialect_detail_screen.dart';

class DialectArchiveScreen extends StatelessWidget {
  const DialectArchiveScreen({super.key, required this.bookmarks});

  final BookmarkService bookmarks;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dialect Archive',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: LayoutBuilder(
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
                        'Browse curated regional dialects with name, region, and language.',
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
                            avatar: const Icon(Icons.archive_outlined, size: 16),
                            label: Text('${dialectRegions.length} dialects'),
                            visualDensity: VisualDensity.compact,
                          ),
                          Chip(
                            avatar:
                                const Icon(Icons.translate_outlined, size: 16),
                            label: Text(
                              '${dialectRegions.map((r) => r.language).toSet().length} languages',
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (useList)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: SliverList.separated(
                    itemCount: dialectRegions.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final region = dialectRegions[index];
                      return SizedBox(
                        height: 220,
                        child: DialectArchiveCard(
                          region: region,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => DialectDetailScreen(
                                  region: region,
                                  bookmarks: bookmarks,
                                ),
                              ),
                            );
                          },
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
                        final region = dialectRegions[index];
                        return DialectArchiveCard(
                          region: region,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => DialectDetailScreen(
                                  region: region,
                                  bookmarks: bookmarks,
                                ),
                              ),
                            );
                          },
                        );
                      },
                      childCount: dialectRegions.length,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
