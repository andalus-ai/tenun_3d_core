import 'package:lite_3d_core/lite_3d_core.dart';
import 'material.dart';

/// Wireframe material for technical visualization.
class WireframeMaterial extends Material {
  const WireframeMaterial({
    this.color = const [1.0, 1.0, 1.0, 1.0],
    this.lineWidth = 1.0,
    String? name,
    bool doubleSided = false,
    double opacity = 1.0,
  }) : super(name: name, doubleSided: doubleSided, opacity: opacity);

  final List<double> color;
  final double lineWidth;

  @override
  Material3D toMaterial3D() {
    return Material3D(
      baseColor: [color[0], color[1], color[2]],
      metallic: 0.0,
      roughness: 1.0,
      opacity: opacity,
      name: name,
    );
  }
}
