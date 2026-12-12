/// Evolves the simple Material3D into a hierarchy of material types
/// supporting PBR, Phong, Unlit, Wireframe, Gradient, Heatmap, and custom shaders.
library;

import 'package:lite_3d_core/lite_3d_core.dart';

/// Base class for all material types.
abstract class Material {
  const Material({this.name, this.doubleSided = false, this.opacity = 1.0});

  final String? name;
  final bool doubleSided;
  final double opacity;

  /// Converts this material to the base Material3D format.
  Material3D toMaterial3D();
}
