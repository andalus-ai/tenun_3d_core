import 'package:lite_3d_core/lite_3d_core.dart';
import 'color_map.dart';
import 'material.dart';

/// Heatmap material for data visualization.
class HeatmapMaterial extends Material {
  const HeatmapMaterial({
    required this.minValue,
    required this.maxValue,
    this.colorMap = ColorMap.viridis,
    String? name,
    bool doubleSided = false,
    double opacity = 1.0,
  }) : super(name: name, doubleSided: doubleSided, opacity: opacity);

  final double minValue;
  final double maxValue;
  final ColorMap colorMap;

  @override
  Material3D toMaterial3D() {
    // Return middle of colormap as base
    final midColor = colorMap.getColorAt(0.5);
    return Material3D(
      baseColor: [midColor[0], midColor[1], midColor[2]],
      metallic: 0.0,
      roughness: 0.5,
      opacity: opacity,
      name: name,
    );
  }

  /// Gets color for a specific value.
  List<double> getColorForValue(double value) {
    final t = ((value - minValue) / (maxValue - minValue)).clamp(0.0, 1.0);
    return colorMap.getColorAt(t);
  }
}
