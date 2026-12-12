import 'package:lite_3d_core/lite_3d_core.dart';
import 'material.dart';

/// Unlit material for flat shading without lighting calculations.
class UnlitMaterial extends Material {
  const UnlitMaterial({
    required this.color,
    String? name,
    bool doubleSided = false,
    double opacity = 1.0,
  }) : super(name: name, doubleSided: doubleSided, opacity: opacity);

  final List<double> color;

  @override
  Material3D toMaterial3D() {
    return Material3D(
      baseColor: color,
      metallic: 0.0,
      roughness: 1.0,
      opacity: opacity,
      name: name,
    );
  }
}
