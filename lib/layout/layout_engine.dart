/// Layout engine for tenun_3d_core.
///
/// Provides various layout algorithms for positioning chart elements:
/// Cartesian, Polar, Geo, Tree, Force-directed, Treemap, Hex, and Surface layouts.
library;

import 'package:lite_3d_core/lite_3d_core.dart';

/// Base class for all layout engines.
abstract class LayoutEngine {
  const LayoutEngine();

  /// Computes positions for data items.
  ///
  /// Returns a list of (position, metadata) pairs.
  List<(Vec3 position, Map<String, dynamic> metadata)> computeLayout(
    List<Map<String, dynamic>> data,
    LayoutContext context,
  );
}

/// Context passed to layout engines.
class LayoutContext {
  const LayoutContext({
    this.bounds = const (-1.0, -1.0, -1.0, 1.0, 1.0, 1.0),
    this.padding = 0.1,
    this.customParams = const {},
  });

  /// Bounding box as (minX, minY, minZ, maxX, maxY, maxZ).
  final (double, double, double, double, double, double) bounds;

  /// Padding around content (0.0 to 1.0).
  final double padding;

  /// Custom parameters for specific layout types.
  final Map<String, dynamic> customParams;

  /// Gets the center of the bounds.
  Vec3 get center {
    return Vec3(
      (bounds.$1 + bounds.$4) / 2,
      (bounds.$2 + bounds.$5) / 2,
      (bounds.$3 + bounds.$6) / 2,
    );
  }

  /// Gets the size of the bounds.
  Vec3 get size {
    return Vec3(
      bounds.$4 - bounds.$1,
      bounds.$5 - bounds.$2,
      bounds.$6 - bounds.$3,
    );
  }
}
