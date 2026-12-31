import 'package:material_ui/material_ui.dart';

import '../models/dialect_models.dart';

class RegionMapWidget extends StatelessWidget {
  const RegionMapWidget({
    super.key,
    required this.regions,
    this.selectedRegionId,
    this.onSelectRegion,
    this.height = 240,
  });

  final List<DialectRegion> regions;
  final String? selectedRegionId;
  final ValueChanged<DialectRegion>? onSelectRegion;
  final double height;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final mapHeight = constraints.maxHeight;

          return Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _MapGridPainter(
                    lineColor: scheme.outlineVariant.withValues(alpha: 0.5),
                    landColor: scheme.primaryContainer.withValues(alpha: 0.35),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surface.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: scheme.outlineVariant),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.explore_outlined,
                        size: 14,
                        color: scheme.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'N',
                        style: textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              for (final region in regions)
                _buildPin(
                  context: context,
                  region: region,
                  x: region.mapX * width,
                  y: region.mapY * mapHeight,
                  isSelected: selectedRegionId == region.id ||
                      regions.length == 1,
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPin({
    required BuildContext context,
    required DialectRegion region,
    required double x,
    required double y,
    required bool isSelected,
  }) {
    final pinSize = isSelected ? 34.0 : 26.0;
    final textTheme = Theme.of(context).textTheme;

    return Positioned(
      left: (x - pinSize / 2).clamp(8.0, double.infinity),
      top: (y - pinSize / 2).clamp(8.0, double.infinity),
      child: GestureDetector(
        onTap: onSelectRegion == null ? null : () => onSelectRegion!(region),
        child: Tooltip(
          message: '${region.name} (${region.state})',
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: pinSize,
                height: pinSize,
                decoration: BoxDecoration(
                  color: region.accentColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: isSelected ? 3 : 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: region.accentColor.withValues(alpha: 0.4),
                      blurRadius: isSelected ? 10 : 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.location_on,
                  color: Colors.white,
                  size: isSelected ? 18 : 14,
                ),
              ),
              if (isSelected)
                Container(
                  margin: const EdgeInsets.only(top: 3),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    region.name,
                    style: textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  const _MapGridPainter({
    required this.lineColor,
    required this.landColor,
  });

  final Color lineColor;
  final Color landColor;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = lineColor
      ..strokeWidth = 0.8;

    const cols = 6;
    const rows = 4;
    for (var i = 1; i < cols; i++) {
      final x = size.width * i / cols;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (var j = 1; j < rows; j++) {
      final y = size.height * j / rows;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final landPaint = Paint()..color = landColor;

    // Stylized UK landmass blob (top-left)
    final ukPath = Path()
      ..moveTo(size.width * 0.14, size.height * 0.10)
      ..quadraticBezierTo(
        size.width * 0.30,
        size.height * 0.08,
        size.width * 0.31,
        size.height * 0.28,
      )
      ..quadraticBezierTo(
        size.width * 0.24,
        size.height * 0.42,
        size.width * 0.12,
        size.height * 0.34,
      )
      ..close();
    canvas.drawPath(ukPath, landPaint);

    // Stylized India peninsula blob (right/center-bottom)
    final indiaPath = Path()
      ..moveTo(size.width * 0.56, size.height * 0.24)
      ..quadraticBezierTo(
        size.width * 0.88,
        size.height * 0.20,
        size.width * 0.90,
        size.height * 0.44,
      )
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.88,
        size.width * 0.64,
        size.height * 0.92,
      )
      ..quadraticBezierTo(
        size.width * 0.46,
        size.height * 0.68,
        size.width * 0.50,
        size.height * 0.40,
      )
      ..close();
    canvas.drawPath(indiaPath, landPaint);
  }

  @override
  bool shouldRepaint(covariant _MapGridPainter oldDelegate) =>
      lineColor != oldDelegate.lineColor || landColor != oldDelegate.landColor;
}
