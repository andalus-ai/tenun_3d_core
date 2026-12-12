import 'dart:math' as math;

import 'package:lite_3d_core/lite_3d_core.dart';
import 'layout_engine.dart';

/// Tree layout for hierarchical data.
class TreeLayout extends LayoutEngine {
  const TreeLayout({
    this.orientation = TreeOrientation.topDown,
    this.levelSpacing = 1.0,
    this.siblingSpacing = 0.5,
  });

  /// Direction of tree growth.
  final TreeOrientation orientation;

  /// Spacing between levels.
  final double levelSpacing;

  /// Spacing between siblings.
  final double siblingSpacing;

  @override
  List<(Vec3, Map<String, dynamic>)> computeLayout(
    List<Map<String, dynamic>> data,
    LayoutContext context,
  ) {
    // Simplified tree layout - would need proper tree structure input
    final results = <(Vec3, Map<String, dynamic>)>[];

    for (var i = 0; i < data.length; i++) {
      final item = data[i];
      final depth = (item['depth'] as int?) ?? 0;
      final index = (item['index'] as int?) ?? i;

      double x, y, z;

      switch (orientation) {
        case TreeOrientation.topDown:
          x = index * siblingSpacing;
          y = -depth * levelSpacing;
          z = 0;
          break;
        case TreeOrientation.leftToRight:
          x = depth * levelSpacing;
          y = index * siblingSpacing;
          z = 0;
          break;
        case TreeOrientation.radial:
          final angle = (index / data.length) * 2 * math.pi;
          final radius = depth * levelSpacing;
          x = math.cos(angle) * radius;
          y = 0;
          z = math.sin(angle) * radius;
          break;
      }

      results.add((
        Vec3(x, y, z),
        {'depth': depth, 'index': index, 'value': item['value']},
      ));
    }

    return results;
  }
}

/// Tree orientation options.
enum TreeOrientation { topDown, leftToRight, radial }
