import 'package:lite_3d_core/lite_3d_core.dart';
import 'material.dart';

/// Standard PBR (Physically Based Rendering) material.
///
/// Uses metallic/roughness model compatible with glTF 2.0.
class PBRMaterial extends Material {
  const PBRMaterial({
    this.baseColor = const [1.0, 1.0, 1.0, 1.0],
    this.metallic = 0.0,
    this.roughness = 1.0,
    this.emissive = const [0.0, 0.0, 0.0],
    this.normalScale = 1.0,
    this.occlusionStrength = 1.0,
    super.name,
    super.doubleSided,
    super.opacity,
  });

  /// RGBA base color factor [r, g, b, a].
  final List<double> baseColor;

  /// Metallic factor (0.0 = non-metallic, 1.0 = fully metallic).
  final double metallic;

  /// Roughness factor (0.0 = smooth/glossy, 1.0 = rough/matte).
  final double roughness;

  /// Emissive color [r, g, b] for self-illumination.
  final List<double> emissive;

  /// Normal map scale factor.
  final double normalScale;

  /// Occlusion strength (0.0 = no occlusion, 1.0 = full occlusion).
  final double occlusionStrength;

  @override
  Material3D toMaterial3D() {
    return Material3D(
      baseColor: [baseColor[0], baseColor[1], baseColor[2]],
      metallic: metallic,
      roughness: roughness,
      opacity: opacity < 1.0
          ? opacity
          : baseColor.length > 3
          ? baseColor[3]
          : 1.0,
      name: name,
    );
  }
}
