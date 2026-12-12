import 'dart:math' as math;

import 'package:lite_3d_core/lite_3d_core.dart';
import 'layout_engine.dart';

/// Hexagonal grid layout.
class HexLayout extends LayoutEngine {
  const HexLayout({
    this.hexSize = 0.5,
    this.orientation = HexOrientation.pointy,
  });

  /// Size of each hexagon (distance from center to vertex).
  final double hexSize;

  /// Hexagon orientation.
  final HexOrientation orientation;

  @override
  List<(Vec3, Map<String, dynamic>)> computeLayout(
    List<Map<String, dynamic>> data,
    LayoutContext context,
  ) {
    final results = <(Vec3, Map<String, dynamic>)>[];
    final center = context.center;

    var index = 0;
    var ring = 0;
    var posInRing = 0;

    for (final item in data) {
      final (q, r) = _hexCoords(ring, posInRing);

      double x, z;
      if (orientation == HexOrientation.pointy) {
        x = hexSize * math.sqrt(3) * (q + r / 2);
        z = hexSize * 3 / 2 * r;
      } else {
        x = hexSize * 3 / 2 * q;
        z = hexSize * math.sqrt(3) * (r + q / 2);
      }

      results.add((
        Vec3(center.x + x, center.y, center.z + z),
        {'value': item['value'], 'hexQ': q, 'hexR': r, 'ring': ring},
      ));

      // Move to next hex position
      posInRing++;
      if (posInRing >= 6 * ring && ring > 0) {
        ring++;
        posInRing = 0;
      } else if (ring == 0) {
        ring = 1;
      }
    }

    return results;
  }

  (int, int) _hexCoords(int ring, int posInRing) {
    if (ring == 0) return (0, 0);

    // Start at top-left corner and go clockwise
    final directions = [(1, -1), (1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1)];

    var q = -ring + 1;
    var r = 0;
    var side = 0;
    var stepsOnSide = 0;

    for (var i = 0; i < posInRing; i++) {
      q += directions[side].$1;
      r += directions[side].$2;
      stepsOnSide++;
      if (stepsOnSide >= ring) {
        side = (side + 1) % 6;
        stepsOnSide = 0;
      }
    }

    return (q, r);
  }
}

/// Hexagon orientation options.
enum HexOrientation {
  /// Pointy-top hexagons.
  pointy,

  /// Flat-top hexagons.
  flat,
}
