import 'dart:math' as math;

import 'package:lite_3d_core/lite_3d_core.dart';
import 'layout_engine.dart';

/// Geographic layout for map-based visualizations.
class GeoLayout extends LayoutEngine {
  const GeoLayout({
    this.projection = GeoProjection.mercator,
    this.center = const (0.0, 0.0),
    this.scale = 1.0,
  });

  /// Map projection to use.
  final GeoProjection projection;

  /// Center point as (longitude, latitude).
  final (double, double) center;

  /// Scale multiplier.
  final double scale;

  @override
  List<(Vec3, Map<String, dynamic>)> computeLayout(
    List<Map<String, dynamic>> data,
    LayoutContext context,
  ) {
    final results = <(Vec3, Map<String, dynamic>)>[];
    final center = context.center;
    final size = context.size;

    for (final item in data) {
      final lat = (item['latitude'] as num?)?.toDouble() ?? 0;
      final lng = (item['longitude'] as num?)?.toDouble() ?? 0;

      final (x, y) = _project(lng, lat);

      final worldX = center.x + x * size.x * scale;
      final worldZ = center.z + y * size.z * scale;
      final worldY = center.y;

      results.add((
        Vec3(worldX, worldY, worldZ),
        {
          'latitude': lat,
          'longitude': lng,
          'value': item['value'],
          'projectedX': x,
          'projectedY': y,
        },
      ));
    }

    return results;
  }

  (double, double) _project(double lng, double lat) {
    final lngRad = lng * math.pi / 180;
    final latRad = lat * math.pi / 180;

    switch (projection) {
      case GeoProjection.mercator:
        final x = lngRad;
        final y = math.log(math.tan(math.pi / 4 + latRad / 2));
        return (x, y.clamp(-2.0, 2.0));

      case GeoProjection.equirectangular:
        return (lngRad, latRad);

      case GeoProjection.stereographic:
        final k = 2 / (1 + math.cos(latRad) * math.cos(lngRad));
        return (k * math.cos(latRad) * math.sin(lngRad), k * math.sin(latRad));

      case GeoProjection.orthographic:
        return (math.cos(latRad) * math.sin(lngRad), math.sin(latRad));
    }
  }
}

/// Geographic projection types.
enum GeoProjection {
  /// Mercator projection (preserves angles, distorts area).
  mercator,

  /// Equirectangular projection (simple lat/lng to x/y).
  equirectangular,

  /// Stereographic projection (preserves circles).
  stereographic,

  /// Orthographic projection (appears spherical).
  orthographic,
}
