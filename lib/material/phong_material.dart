import 'package:lite_3d_core/lite_3d_core.dart';
import 'material.dart';

/// Phong/Blinn-Phong material for non-PBR rendering.
class PhongMaterial extends Material {
  const PhongMaterial({
    this.diffuse = const [1.0, 1.0, 1.0],
    this.specular = const [0.5, 0.5, 0.5],
    this.shininess = 32.0,
    this.ambient = const [0.2, 0.2, 0.2],
    String? name,
    bool doubleSided = false,
    double opacity = 1.0,
  }) : super(name: name, doubleSided: doubleSided, opacity: opacity);

  final List<double> diffuse;
  final List<double> specular;
  final double shininess;
  final List<double> ambient;

  @override
  Material3D toMaterial3D() {
    // Approximate Phong as PBR
    return Material3D(
      baseColor: diffuse,
      metallic: 0.0,
      roughness: 1.0 - (shininess / 128.0),
      opacity: opacity,
      name: name,
    );
  }
}
