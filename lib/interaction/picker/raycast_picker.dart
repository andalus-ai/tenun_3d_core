import 'package:lite_3d_core/lite_3d_core.dart';

import 'picker.dart';

/// Future raycast-based picker for backends with raycasting support.
class RaycastPicker extends Picker {
  const RaycastPicker({this.triangleAccuracy = true});

  /// Whether to do per-triangle intersection tests (more accurate but slower).
  final bool triangleAccuracy;

  @override
  PickResult pick(Ray ray, World world) {
    // TODO: Implement proper ray-triangle intersection
    // This would iterate through mesh entities and test intersections
    return PickResult.miss();
  }

  /// Tests intersection between a ray and a triangle.
  static PickResult? rayTriangleIntersection({
    required Ray ray,
    required Vec3 v0,
    required Vec3 v1,
    required Vec3 v2,
    Entity? entity,
  }) {
    // Möller–Trumbore ray-triangle intersection algorithm
    final edge1 = v1 - v0;
    final edge2 = v2 - v0;
    final h = ray.direction.cross(edge2);
    final a = edge1.dot(h);

    if (a.abs() < 1e-10) {
      return null; // Ray parallel to triangle
    }

    final f = 1.0 / a;
    final s = ray.origin - v0;
    final u = f * s.dot(h);

    if (u < 0.0 || u > 1.0) {
      return null;
    }

    final q = s.cross(edge1);
    final v = f * ray.direction.dot(q);

    if (v < 0.0 || u + v > 1.0) {
      return null;
    }

    final t = f * edge2.dot(q);

    if (t < 1e-10) {
      return null; // Intersection behind ray origin
    }

    final point = ray.pointAt(t);
    final normal = edge1.cross(edge2).normalized();

    return PickResult.hit(
      entity: entity ?? Entity(id: EntityId.newId()),
      point: point,
      normal: normal,
      distance: t,
      uv: [u, v],
    );
  }
}
