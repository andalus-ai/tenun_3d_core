/// Interaction system for tenun_3d_core.
///
/// Provides picking, hit testing, selection, hover, and tooltip abstractions.
/// This allows swapping between different picking implementations (e.g.,
/// LegendPicker vs RaycastPicker) without API changes.
library;

import 'package:lite_3d_core/lite_3d_core.dart';

/// Result of a pick/raycast operation.
class PickResult {
  const PickResult({
    this.hit = false,
    this.entity,
    this.point,
    this.normal,
    this.distance,
    this.uv,
    this.faceIndex,
  });

  /// Whether the ray hit anything.
  final bool hit;

  /// The entity that was hit (if any).
  final Entity? entity;

  /// World-space position of the hit.
  final Vec3? point;

  /// World-space normal at the hit point.
  final Vec3? normal;

  /// Distance from ray origin to hit point.
  final double? distance;

  /// UV coordinates at hit point (if available).
  final List<double>? uv;

  /// Index of the triangle face that was hit.
  final int? faceIndex;

  /// Creates a miss result.
  factory PickResult.miss() {
    return const PickResult(hit: false);
  }

  /// Creates a hit result.
  factory PickResult.hit({
    required Entity entity,
    required Vec3 point,
    required Vec3 normal,
    required double distance,
    List<double>? uv,
    int? faceIndex,
  }) {
    return PickResult(
      hit: true,
      entity: entity,
      point: point,
      normal: normal,
      distance: distance,
      uv: uv,
      faceIndex: faceIndex,
    );
  }
}

/// A ray for picking operations.
class Ray {
  const Ray({required this.origin, required this.direction});

  /// Origin point of the ray.
  final Vec3 origin;

  /// Normalized direction vector of the ray.
  final Vec3 direction;

  /// Gets a point along the ray at distance t.
  Vec3 pointAt(double t) => origin + direction * t;
}

/// Abstract base for picking implementations.
abstract class Picker {
  const Picker();

  /// Performs a pick test with the given ray.
  PickResult pick(Ray ray, World world);

  /// Performs a multi-pick test, returning all hits sorted by distance.
  List<PickResult> pickAll(Ray ray, World world) {
    final result = pick(ray, world);
    return result.hit ? [result] : [];
  }
}

/// Strategy for matching picks to entities.
enum MatchStrategy {
  /// Pick the nearest entity.
  nearest,

  /// Pick based on screen-space bounds.
  screenBounds,

  /// Pick based on data ID matching.
  dataId,
}
