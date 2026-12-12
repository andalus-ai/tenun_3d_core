import 'dart:math' as math;

import 'package:lite_3d_core/lite_3d_core.dart';

import 'picker/picker.dart';

/// Hit test utilities.
class HitTestUtils {
  /// Computes the bounding sphere of a mesh.
  static (Vec3 center, double radius) computeBoundingSphere(MeshData mesh) {
    if (mesh.vertexCount == 0) {
      return (Vec3.zero, 0.0);
    }

    var minX = double.infinity;
    var minY = double.infinity;
    var minZ = double.infinity;
    var maxX = double.negativeInfinity;
    var maxY = double.negativeInfinity;
    var maxZ = double.negativeInfinity;

    for (var i = 0; i < mesh.positions.length; i += 3) {
      final x = mesh.positions[i];
      final y = mesh.positions[i + 1];
      final z = mesh.positions[i + 2];

      if (x < minX) minX = x;
      if (y < minY) minY = y;
      if (z < minZ) minZ = z;
      if (x > maxX) maxX = x;
      if (y > maxY) maxY = y;
      if (z > maxZ) maxZ = z;
    }

    final center = Vec3(
      (minX + maxX) / 2,
      (minY + maxY) / 2,
      (minZ + maxZ) / 2,
    );

    var maxDistSq = 0.0;
    for (var i = 0; i < mesh.positions.length; i += 3) {
      final dx = mesh.positions[i] - center.x;
      final dy = mesh.positions[i + 1] - center.y;
      final dz = mesh.positions[i + 2] - center.z;
      final distSq = dx * dx + dy * dy + dz * dz;
      if (distSq > maxDistSq) maxDistSq = distSq;
    }

    return (center, math.sqrt(maxDistSq));
  }

  /// Tests if a ray intersects a sphere.
  static bool raySphereIntersection({
    required Ray ray,
    required Vec3 center,
    required double radius,
  }) {
    final oc = ray.origin - center;
    final b = oc.dot(ray.direction);
    final c = oc.dot(oc) - radius * radius;
    final discriminant = b * b - c;

    return discriminant >= 0 && b < 0;
  }
}
