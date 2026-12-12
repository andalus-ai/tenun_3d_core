import 'package:lite_3d_core/lite_3d_core.dart';
import 'layout_engine.dart';

/// Cartesian grid layout for bar charts, scatter plots, etc.
class CartesianLayout extends LayoutEngine {
  const CartesianLayout({
    this.orientation = AxisOrientation.yUp,
    this.barGap = 0.2,
    this.groupGap = 0.5,
  });

  /// Which axis represents the value direction.
  final AxisOrientation orientation;

  /// Gap between bars within a group (as fraction of bar size).
  final double barGap;

  /// Gap between groups (as fraction of bar size).
  final double groupGap;

  @override
  List<(Vec3, Map<String, dynamic>)> computeLayout(
    List<Map<String, dynamic>> data,
    LayoutContext context,
  ) {
    final results = <(Vec3, Map<String, dynamic>)>[];
    final size = context.size;
    final center = context.center;

    // Calculate available space after padding
    final availWidth = size.x * (1 - context.padding * 2);
    final availHeight = size.y * (1 - context.padding * 2);
    final availDepth = size.z * (1 - context.padding * 2);

    // Group data by category if present
    final groups = <String, List<Map<String, dynamic>>>{};
    for (final item in data) {
      final group = item['group']?.toString() ?? 'default';
      groups.putIfAbsent(group, () => []).add(item);
    }

    final groupCount = groups.length;
    final maxGroupSize = groups.values
        .map((g) => g.length)
        .reduce((a, b) => a > b ? a : b);

    var groupIdx = 0;
    for (final entry in groups.entries) {
      final group = entry.value;
      final itemCount = group.length;

      for (var i = 0; i < itemCount; i++) {
        final item = group[i];

        double x, y, z;

        switch (orientation) {
          case AxisOrientation.yUp:
            // Bars rise along Y, arranged along X
            final totalItems = groupCount * maxGroupSize;
            final spacing = availWidth / totalItems;
            final baseX = context.bounds.$1 + context.padding * size.x;
            x = baseX + (groupIdx * maxGroupSize + i) * spacing + spacing / 2;
            y = context.bounds.$2 + context.padding * size.y;
            z = 0;
            break;

          case AxisOrientation.zUp:
            // For 3D charts where Z is up
            final totalItems = groupCount * maxGroupSize;
            final spacing = availWidth / totalItems;
            x =
                context.bounds.$1 +
                context.padding * size.x +
                (groupIdx * maxGroupSize + i) * spacing +
                spacing / 2;
            y = 0;
            z = context.bounds.$3 + context.padding * size.z;
            break;

          case AxisOrientation.xUp:
            // Uncommon but supported
            x = 0;
            y =
                context.bounds.$2 +
                context.padding * size.y +
                (groupIdx * maxGroupSize + i) *
                    (availDepth / (groupCount * maxGroupSize));
            z = context.bounds.$3 + context.padding * size.z;
            break;
        }

        results.add((
          Vec3(x, y, z),
          {
            'value': item['value'],
            'category': item['category'],
            'group': entry.key,
            'index': i,
          },
        ));
      }

      groupIdx++;
    }

    return results;
  }
}

/// Orientation for cartesian layouts.
enum AxisOrientation {
  /// Y-axis points up (standard 2D chart style).
  yUp,

  /// Z-axis points up (common in 3D visualization).
  zUp,

  /// X-axis points up (less common).
  xUp,
}
