import 'package:lite_3d_core/lite_3d_core.dart';
import 'layout_engine.dart';

/// Surface layout for 3D surface plots.
class SurfaceLayout extends LayoutEngine {
  const SurfaceLayout({
    this.gridWidth = 20,
    this.gridDepth = 20,
    this.scaleHeight = 1.0,
  });

  /// Number of grid points along width.
  final int gridWidth;

  /// Number of grid points along depth.
  final int gridDepth;

  /// Height scaling factor.
  final double scaleHeight;

  @override
  List<(Vec3, Map<String, dynamic>)> computeLayout(
    List<Map<String, dynamic>> data,
    LayoutContext context,
  ) {
    final results = <(Vec3, Map<String, dynamic>)>[];
    final size = context.size;
    final center = context.center;

    for (var i = 0; i < gridWidth; i++) {
      for (var j = 0; j < gridDepth; j++) {
        final u = i / (gridWidth - 1);
        final v = j / (gridDepth - 1);

        // Find corresponding data value (interpolation would be better)
        final dataIndex = (u * v * data.length).round().clamp(
          0,
          data.length - 1,
        );
        final value = (data[dataIndex]['value'] as num?)?.toDouble() ?? 0;

        final x = context.bounds.$1 + u * size.x;
        final z = context.bounds.$3 + v * size.z;
        final y = center.y + value * scaleHeight;

        results.add((
          Vec3(x, y, z),
          {'u': u, 'v': v, 'gridX': i, 'gridZ': j, 'value': value},
        ));
      }
    }

    return results;
  }
}
