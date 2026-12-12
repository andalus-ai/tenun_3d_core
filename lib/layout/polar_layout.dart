import 'dart:math' as math;

import 'package:lite_3d_core/lite_3d_core.dart';
import 'layout_engine.dart';

/// Polar layout for pie charts, radar charts, etc.
class PolarLayout extends LayoutEngine {
  const PolarLayout({
    this.startAngle = 0.0,
    this.sweepAngle = 2 * math.pi,
    this.innerRadius = 0.0,
    this.outerRadius = 1.0,
    this.angularPadding = 0.02,
  });

  /// Starting angle in radians (0 = along positive X axis).
  final double startAngle;

  /// Total sweep angle in radians (2π = full circle).
  final double sweepAngle;

  /// Inner radius (0 = pie chart, >0 = donut chart).
  final double innerRadius;

  /// Outer radius scale.
  final double outerRadius;

  /// Angular padding between slices (as fraction of slice angle).
  final double angularPadding;

  @override
  List<(Vec3, Map<String, dynamic>)> computeLayout(
    List<Map<String, dynamic>> data,
    LayoutContext context,
  ) {
    final results = <(Vec3, Map<String, dynamic>)>[];
    final center = context.center;

    // Calculate total value for proportional sizing
    final total = data.fold<double>(
      0,
      (sum, item) => sum + ((item['value'] as num?)?.toDouble() ?? 0),
    );

    var currentAngle = startAngle;
    final effectiveSweep = sweepAngle * (1 - angularPadding * data.length);
    final paddingPerSlice = (sweepAngle - effectiveSweep) / data.length;

    for (final item in data) {
      final value = (item['value'] as num?)?.toDouble() ?? 0;
      final proportion = total > 0 ? value / total : 1.0 / data.length;
      final sliceAngle = proportion * effectiveSweep;

      // Calculate midpoint angle for positioning
      final midAngle = currentAngle + sliceAngle / 2;

      // Position at average radius, midpoint angle
      final avgRadius =
          (innerRadius + outerRadius) /
          2 *
          math.min(context.size.x, context.size.y) /
          2;

      final x = center.x + math.cos(midAngle) * avgRadius;
      final z = center.z + math.sin(midAngle) * avgRadius;
      final y = center.y;

      results.add((
        Vec3(x, y, z),
        {
          'value': value,
          'proportion': proportion,
          'startAngle': currentAngle,
          'endAngle': currentAngle + sliceAngle,
          'midAngle': midAngle,
          'innerRadius':
              innerRadius * math.min(context.size.x, context.size.y) / 2,
          'outerRadius':
              outerRadius * math.min(context.size.x, context.size.y) / 2,
          'height': value, // For extrusion
        },
      ));

      currentAngle += sliceAngle + paddingPerSlice;
    }

    return results;
  }
}
